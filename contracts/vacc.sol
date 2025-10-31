pragma solidity >=0.4.22 <0.9.0;

contract Vaccine_available {
    
    uint noofnodes = 6;
    uint16[] avail = [ 200, 400, 600, 500, 100, 150 ];
    string[] addr = [ "Max Hospital","APJ Hospital","RamaKrishna Hospital", "Shree Vaccine Center", "Das girls High school", "Prashant General Hospital" ];
    uint32[] pin = [110092,110093,110094,110092,110094,110092];
     
    function return_avail_vacc(uint32 location) view public returns(uint16){
        uint i; 
        uint16 count = 0;
        for(i=0;i<noofnodes && i>=0;i++){
            if(pin[i]==location){
                count = count + avail[i];
            }
        }
        return count;
    }
    
    function generate_id(string memory name) internal pure returns (bytes32 result){
        //return keccak256(block.timestamp);
        return keccak256(bytes(name));
    }
    
    //Function returns id, Address of center and slot
    function booking(uint32 location, string memory name, uint8 slot) internal returns(bytes32, string memory, uint8, uint32){
        uint i; 
        bytes32 id = 0;
        for(i=0;i<noofnodes && i>=0;i++){
            if(pin[i]==location && avail[i] != 0){
                id = generate_id(name);
                avail[i] = avail[i] - 1;
                return (id,addr[i],slot,location);
            }
        }
        return (0,"No Slot available for this location",slot,location);
    }
    
    function confirm_booking(uint32 location, string memory name, uint8 slot) public returns(bytes32, string memory, uint8, uint32){
        return booking(location, name, slot);
    }
}