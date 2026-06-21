// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CourierSupplyChain {

    struct Parcel {
        string parcelId;
        string sender;
        string receiver;
        string status;
    }

    mapping(string => Parcel) public parcels;

    event ParcelAdded(
        string parcelId,
        string sender,
        string receiver,
        string status
    );

    event StatusUpdated(
        string parcelId,
        string newStatus
    );

    function initializeLedger() public {

        parcels["P001"] = Parcel(
            "P001",
            "Chennai",
            "Bangalore",
            "Dispatched"
        );

        parcels["P002"] = Parcel(
            "P002",
            "Mumbai",
            "Delhi",
            "In Transit"
        );

        parcels["P003"] = Parcel(
            "P003",
            "Coimbatore",
            "Hyderabad",
            "Delivered"
        );
    }

    function addParcel(
        string memory _parcelId,
        string memory _sender,
        string memory _receiver,
        string memory _status
    ) public {

        parcels[_parcelId] = Parcel(
            _parcelId,
            _sender,
            _receiver,
            _status
        );

        emit ParcelAdded(
            _parcelId,
            _sender,
            _receiver,
            _status
        );
    }

    function updateParcelStatus(
        string memory _parcelId,
        string memory _status
    ) public {

        parcels[_parcelId].status = _status;

        emit StatusUpdated(
            _parcelId,
            _status
        );
    }

    function getParcelDetails(
        string memory _parcelId
    )
    public
    view
    returns(
        string memory,
        string memory,
        string memory,
        string memory
    )
    {

        Parcel memory p = parcels[_parcelId];

        return(
            p.parcelId,
            p.sender,
            p.receiver,
            p.status
        );
    }
}