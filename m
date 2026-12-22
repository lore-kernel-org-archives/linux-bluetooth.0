Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948452;
	b=wk8dyXSjmW/d8VT/MtfhOQttS/Sav2FtYgioCcBmHMz7LfeWC4OEvsVockwDBMNggubj
	 WcEZxiSck6T497ME3bOhTGhfPoOmDqiY+NeGMa6PhQWzOOBq/Ww+WuXiQE/XvBEAG5Zut
	 X9Lpjq8vAMb/GVgqfvWwx2ROrzznhT6hLB7FHyyLr8JSCYrREEVwR1AXdUyLu8Pz/qrKL
	 tdhcaoS7WhY3P/JSO9c+uE/3PdCoiHTX7bmViJbNGnMKAiaonWz7aOGzC1AlDyjn2TgQU
	 e80o9m/j2vMdqvRkP9Y+faUgAYMg7d06dK3UqyKUgmi0dTxQpjqKHIgRlzTTbNy+grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0iFwmBPiMwrQWEFxuNpOqPglkJQQG7uPGv5an7E1QDM=;
	b=Lq6VMVPKv555BTtRna1FkvjOczzdymWYca4sp02th0IZT6qhzhEfIDt6FNmDV2Jq8Bky
	 x1JS6hQCA2/4xr1IMe/n0B6MdIrlJQrC+o4OzEZECVuhziUNpzgY7d871h0wXBwijokc3
	 9SmpPj2XzcM1kd9lGO6Fd4+5g3REpz6KMtRdIOhrtHccSt9BCATb1OJyEFmekQrlu11u/
	 cKirY+PxD1QxausWi+mCgKbpbPi2Kbv1g507o2DHYOgfV+oqPW+LBnVDtZ0QkLWmr6Mkk
	 3U4EWAubqdN1xcrUS9dC8dwFXkofQOEqpl3b4ngF3BFbr3+4oc3Y8L3GiPnjFAUxbIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtI3BufE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249F1606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtI3BufE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f076c2b102so65595f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948450; x=1798553250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iFwmBPiMwrQWEFxuNpOqPglkJQQG7uPGv5an7E1QDM=;
        b=MtI3BufEQRGkKLYXWtX4EfvCXya6aq75ZU0Eiz7pS4Q8cLFwxKLbh60VDhRf6HjgLI
         8viVv5/9Qc2XzlA8u2MA6azJZT+PDOPbtEgcASLPMBKSCVODdedLtwYXbvhtXPd6lNl0
         dDaxY/uLfXXIt2JGeRy3n4wQ2xqHaYtV95FhcAo+f1r4I2pNXulGGpE0W0LCd+z/8Izu
         foBBVYIS+LHg+S7O/5/Eschzw7h6Tq1/5KaHamOiltKxV7vO/15rAuPLAJCLbkYTKFMK
         VQ3mAj2wBcFFvTjIsdyatnDfLiAXququHVbGZYvhEE73A0ZilE8r0n8QC3hJmxA1m1CA
         wGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948450; x=1798553250;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iFwmBPiMwrQWEFxuNpOqPglkJQQG7uPGv5an7E1QDM=;
        b=GMirInhgd19pHpiYS2rmPAsejGKUQBWyFCZvNzi6kdPXbQIVkyat4+ZslS4B3oRPgw
         tgwt7V3l29We5pQwxR76LHxKgS46kcS2che4cBmwHVodDUpBhuyLUASBYsvHGXbc1IWn
         VndKU9QREbfdnrMdlXj/9hbNzUtmS7H8SdQQJJ+5YYfUiHF7GS79m2PtEP/1TMLaMYaT
         4XN7RnlxwGPIPCpxuUQUi2CdJRz6oOGERRRp5xCzAAsve+QO8M57LpY/b1Tm+NT4PJJb
         vc1WSBltR9lvu84/saLa6tbkyYFdggVht1RpT/ZPES652ELWdR5qXcWSyHlEdK5P16rl
         W55w==
X-Gm-Message-State: AB4q+uH8ma1KhPt/PmUWyzQplVox61XFYePREw9jm+fDl1gDXjac1TpZ
	GNbUwDBZ1Gc0P9yvfP1quQf+ug6tSnoxocDwaSiPTFTkRBVTetzzLY1X0y+pfrHq
X-Gm-Gg: AZFdTZcmtZO6H6JyV/xDfi3xCTHNtPR2LQJ93jkTd9K4gXYZEH879fvWpdOBjzpoAJg
	Wy7xHIOjItiAn0oopTRfgp7tWMnmOzJLmL5sQ60jg3P6h/nowto3eQgsTxcMVtgJLN4Zuf7zbpk
	gvhZuQFxynAVO+HfuW44L1nqZrEB7bNsatDhlpzo5oZ96eIlmxpWt2+lWo8qgfBxuiS618dPguI
	A2GTb0hW2yi+Cpd/Ct0o4H2BRaAt+xRqMvrMPiHXKYfx4IdOlEBYbW2sT5hdmQAziAGCYY07s31
	UUDNrq78NU93pJg2kh2nnm89sYQeOmDYyzBgAH5iWc906IN5oMk05Z/WtCF5mJYCL9nCO9e00Am
	2o5oKdf5oqDvKY+1Tib5hmnx3G2RcL9CUqSV1/6JZqCB1nGJygI1uHyVdqSBVmzTwTRSKx/ufmC
	KY5K+yrnkUGGlKcbw/bAu9CnHsiKWuCmE2JlHzXZJRI881767b2Mp4kFEbMVIO0nIVnVE7MBbSC
	CL9BvAP9wxLvV5YMuZAozoDVEAj+AvUlkv5GHR/RhsIqPflZ1KlS1jEzvo6tHwyU0Hk++PQbFhK
	DZvMajCqg74Cpeql+ua3HJpoTOee6YXTnZII8ZW5ILhXR5kpFlzXmn2902DWzwuWrBZEuaKz/xg
	=
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr28696695e9.1.1797948450391;
        Tue, 22 Dec 2026 06:07:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:30 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 0/7] Bluetooth: PA: Periodic advertising sockets
Date: Tue, 22 Dec 2026 15:07:11 +0100
Message-ID: <20261222140718.653612-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Luiz,

this is the socket for periodic advertising, as discussed after I
withdrew the MGMT series [1]: BTPROTO_PA, advertiser side only, plain
periodic advertising and Periodic Advertising with Responses (PAwR).
A socket is one train:

  bind()        controller and advertising SID
  setsockopt()  BT_PA_PARAMS, BT_PA_ADV_DATA
  connect()     to BDADDR_ANY: start the train
  sendmsg()     periodic advertising data, or with PAwR subevent data
  recvmsg()     with PAwR: subevent data requests, response reports
  close()       end the train

One train per controller, and nothing else advertises while it runs.
Power off, suspend and Set Low Energy off end it with an error on the
socket.

 1    The fix sent on 27 November [2], unchanged.
 2    The HCI definitions of PAwR.
 3    A PA_LINK on a controller without ISO buffers.
 4    The socket: start and end of a train.
 5    The exclusion of other advertising while a train runs.
 6    sendmsg() for the periodic advertising data.
 7    PAwR.

Tested with pa-tester, a BlueZ tester which I will send once the
socket is applied, with the other testers, and with a simulated Nordic
controller and a PAwR responder. Until then, two Read Exp Feature cases
of mgmt-tester fail, as the list has one more UUID.

[1] https://lore.kernel.org/linux-bluetooth/20261211092645.139008-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (7):
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: Allow an advertising PA_LINK without ISO buffers
  Bluetooth: PA: Add periodic advertising sockets
  Bluetooth: Keep other advertising off the train of a PA socket
  Bluetooth: PA: Set the periodic advertising data with sendmsg()
  Bluetooth: PA: Add Periodic Advertising with Responses

 include/net/bluetooth/bluetooth.h |  32 +-
 include/net/bluetooth/hci.h       |  59 +++
 include/net/bluetooth/hci_core.h  |  14 +
 include/net/bluetooth/hci_sync.h  |   6 +
 include/net/bluetooth/pa.h        |  56 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/hci_conn.c          |  16 +-
 net/bluetooth/hci_core.c          |   5 +-
 net/bluetooth/hci_event.c         |  59 +++
 net/bluetooth/hci_sync.c          | 105 +++-
 net/bluetooth/mgmt.c              | 100 +++-
 net/bluetooth/pa.c                | 847 ++++++++++++++++++++++++++++++
 13 files changed, 1296 insertions(+), 9 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

-- 
2.47.3

