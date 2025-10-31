Required Software Installation:

Here are the depedent packages required to implement software on the PC(Windows/Ubuntu).

    1. Node.js (https://nodejs.org/en/). 
       This will download both node.js and npm package manager. To test the successfull intallation, open command prompt/terminal and type node -v and npm -v.
    2. Ganache (https://www.trufflesuite.com/ganache)
       This is the software which hosts smartcontract on blockchain network on localhost. Install and click on quicksetup.
    3. Git : Windows - https://git-scm.com/downloads
             Ubuntu - sudo apt install git

Code Installation:

Ensure that we are on fresh and new directory and ganache is running.
 
    1. Clone the repository.
    2. Open ternimal/command prompt inside the cloned repository.
    3. Run command 
        truffle compile
        truffle migrate 
    4. On terminal/command prompt, we will get something like this:
        2_vacc_migrations.js
            ====================

            Deploying 'Vaccine_available'
            -----------------------------
            > transaction hash:    0x8d010ccae55f87a449d61c53732fd7b28513ca33c88a97d9399da926f446d407
            > Blocks: 0            Seconds: 0
            > contract address:    0xbcEe0C8b068CD876043bFF3250235dd548038671
            > block number:        18
            > block timestamp:     1623507937
            > account:             0x1bcDfdf23345D956920D4225D7D233ae92ac2F51
            > balance:             99.95968606
            > gas used:            131491 (0x201a3)
            > gas price:           20 gwei
            > value sent:          0 ETH
            > total cost:          0.00262982 ETH


            > Saving migration to chain.
            > Saving artifacts
            -------------------------------------
            > Total cost:          0.00262982 ETH
    
    5. Copy "contract address" and paste it in index.html under web directory as address in script
        var address = "0xbcEe0C8b068CD876043bFF3250235dd548038671";
    6. Run the command 
        truffle test
    7. All the things are done. Now, let's test the functionality. To test run command on terminal/command prompt
        truffle console
        It will open a console like 
            truffle(ganache)> 
    8. On truffle console
        let function = await Vaccine_available.deployed()
        await function.get_vaccine_available(110094)

        Above command Response:
        truffle(ganache)> await vacc.get_vaccine_available(110094)
        BN {
        negative: 0,
        words: [ 500, <1 empty item> ],
        length: 1,
        red: null
        }
        
        We got our data in words row.
    9. Open index.html to varrify the same. 
