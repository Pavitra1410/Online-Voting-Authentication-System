function submitVote(){

    let aadhaar=document.getElementById("aadhaar").value.trim();

    let result=document.getElementById("result");

    result.innerHTML="";
    result.className="";

    if(!/^\d{12}$/.test(aadhaar)){

        result.innerHTML="Please enter a valid 12-digit Aadhaar Number.";

        result.className="error";

        return;

    }

    fetch("/verify",{

        method:"POST",

        headers:{

            "Content-Type":"application/json"

        },

        body:JSON.stringify({

            aadhaar:aadhaar

        })

    })

    .then(response=>response.json())

    .then(data=>{

        let msg=data.message;

        result.innerHTML=msg;

        if(msg.includes("successfully")){

            result.className="success";

        }

        else if(msg.includes("already")){

            result.className="warning";

        }

        else{

            result.className="error";

        }

    })

    .catch(error=>{

        console.log(error);

        result.innerHTML="Unable to connect to the server.";

        result.className="error";

    });

}