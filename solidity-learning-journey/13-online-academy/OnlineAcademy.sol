// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AcademyBase{
    address public owner;
    uint Coursecounter;
    uint Instructorcounter;
    uint Studentscounter;

    struct Course{
        string name;
        uint id;
        bool available;
        uint price;
    }
    Course[] public courses;

     struct Instructor{
        string name;
        uint id;
        address adrs;
    }
    Instructor[] public instructors;

     struct Student{
        string name;
        address adrs;
    }
    Student[] public students;


    //mapping(address => bool) internal ISinstructor;
    mapping(uint => bool) internal ISavailable;
    mapping(uint => uint) internal Itprice;



    event courseLogs(string name, uint indexed id);

    constructor (){
        owner = msg.sender;
    }

    modifier onlyOwner(){
        require(msg.sender == owner, "you need high level permission");
        _;
    }

    function addCourse(string memory Cname, uint Cid, bool Cavailable, uint Cprice) internal onlyOwner{
        uint _Cprice = Cprice * 1 ether;
        courses.push(Course(Cname, Cid, Cavailable, _Cprice));
        Coursecounter = courses.length;
        ISavailable[Cid]= true;
        emit courseLogs(Cname, Cid);
    }

    function getCourses() public view returns(string[] memory){
        string[] memory names = new string[](courses.length);

        for (uint i = 1; i<courses.length ; i++) 
        {
            names[i]=courses[i].name;
        }
        return names;
    }


    function addInstructor(string memory Iname, uint Iid, address Iadrs) private onlyOwner{
        instructors.push(Instructor(Iname, Iid, Iadrs));
        Instructorcounter = instructors.length;
        Instructorcounter++;
        //ISinstructor[Iadrs]= true;
    }

    function getInstructors() internal view returns(string[] memory){
        string[] memory names = new string[](instructors.length);

        for (uint i = 1; i<instructors.length ; i++) 
        {
            names[i]=instructors[i].name;
        }
        return names;
    }

}


contract Academy is AcademyBase{

    /*modifier OnlyInstructor(){
        require(ISinstructor[msg.sender] == true, "Only instructor can do this");
        _;
    }*/

    function StudentSignUp(string memory Sname) public {
        students.push(Student(Sname, msg.sender));
        Studentscounter = students.length;
    }

    function enrollCourse(uint courseID) public payable returns(string memory){
        require(ISavailable[courseID] == true, "Course not available");
        require(msg.value == Itprice[courseID], "You must pay the price of the course");
        return "The course has been purchased you enrolled now";
    }

}


abstract contract Certificates{

    function GetCertificate(uint grade_of_course) internal virtual returns (string memory);
}

contract CompletionCert is Certificates{

    function GetCertificate(uint grade_of_course) pure internal override returns (string memory){
        if (grade_of_course>=60) {
            return "Congratulations! You have earned a certificate for completing the course";
        }else if(grade_of_course<60){
            return "you cannot get certificate you must be score 60 or more";
        }
    }
}

contract PremiumCert is Certificates{

    function GetCertificate(uint grade_of_course) pure internal override returns (string memory){
        if (grade_of_course>=90 && grade_of_course<=100) {
            return "Congratulations! You have earned a Premium certificate for completing the course with high score";
        }else if(grade_of_course<90){
            return "you cannot get Premium certificate you must be score 90 or more";
        }
    }
}

interface IRating {
    function StarsRate(uint stars) external returns(string memory);
    function NotesOrProblems(string memory NotesOrProblems) external returns(string memory);
}

contract StarsRating is IRating {

    uint public stars;
    string public TheNotesOrProblems;

    function StarsRate(uint _stars) external override returns(string memory) {
        stars = _stars;
        return "Thanks for your Rating";
    }

    function NotesOrProblems(string memory _NotesOrProblems) external returns(string memory){
        TheNotesOrProblems = _NotesOrProblems;
        return "Thank you for letting us know that";

    }

}
