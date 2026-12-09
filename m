Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849453;
	b=xpwqGISChT3h1npItOPvENBFyLgSIx+8OIBTEyKnIOgvIXLfC5ddf5r17850XPBvbqNd
	 nQLE2Od8r/KIKQo311xRBcinKOAF+KNKh8N31q+mucFwaYtiyEDkteazKEMx96Uf4F2G8
	 rcVdZdSHPFHEGa4yRB5M173aTSrxv57ZpZGQryCpnI8c9YHmMNBpiuVG++TEMABtbhgxl
	 aQOnrZd1YU5O+KT4WEnRQX8EvSWGBjKe/yJO1G6eMgOla77c0s+q9ohF2TlceBqvTpESG
	 JN3XcoLvHUC7uaGTZva3KnSyIxW+XhYkFun4frzXmSiWxOIVwNws8stD7aTDwoe4Cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
	b=T8JtRmJezcrxRRktofNYUzSyG35THacmj5boX0TDQBnHn2Vh1W3heaS2KJxnVRGJSwvj
	 ta3THduStd93eQi8XkRasuc2aTBIZlTYso5zjXsBTgZ6H+PBkdlGqDSr37l+7DW86ujjb
	 d+HnOJBYCmM4KJlc6d5KZB9VzAsU5UicdIXlIjJrMvR7638n7yVn3XKmIvT1FoSBLpyqj
	 MFH2+LnPcTzgtAGYlxzhE//1VJYoSq++L8sK6gYLD1DStTwFnZA5/cZVO8JxgLsle09oZ
	 OJySrIOPvCw8GSqpLL6gTcesOGSvs5dAOc7wcvwPllNhW42+P1xzo7XwMGwEqN2wJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rj9oKtxR;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F4D606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rj9oKtxR
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e740a7131so585021241.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849451; x=1797454251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=rj9oKtxRPTyrMP7C+JeTd07SF/qSbvsPFceyV0PMJE1pja7HCrjJ3Mz0K1ImfVY7wL
         v6RKA28FVKbVeT4+C42vLUhcnggg+RQEZ6yxAnzfm7W2PasghOCzjWFmHYS5xNUVDZhs
         sYcWOITxwuV03CMeCAjQSoVz6vXa4vvfLj7m+59KcfrZIfry2CbITKF8yPoNXwYGceoU
         Ja8d03dGWCLEv15R0VXgifKIIovds400gELmaSCVeMTeVMb2wgVV3RAhVotM6uskHk0D
         LjgnEzzAOO8hv5PQBX2V8HlXqAgyX4nnFBfo52ERDI9YqgrVvnAPqsEwTeGIJ/HNeGjK
         J8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849451; x=1797454251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=FyzbglqZjHyw3E//h5snxJ/iUoD3BnvY/CIb4zXgqCh33+YlUBkL5u+qvrZIkoWkHa
         vmyhugOwiNCMFSqbETDzMxcyV7QfRxw+LMxa9zPeR7MaH1udCS2APa4Yd4+AJPQfh3gt
         5vOEDCniVCxvCbnrrzyCWwVD/SrAG7EIjvBurY/ZFpWkV9YAjtDJk/oNBokbeqK8rJ/d
         v4ema3Pt7syUjw4UCRLwPJO+5gDVxi4rgf/0xT31YPqiNneJV6kmb+KQMb08zvJlC95/
         HfqqbhBm9f4V8TYvQUjU87KPS/Xx9FH+8FgIdc/XQRk0R2D88xD2fHR4XuTe7Jg80tBk
         /Ahw==
X-Gm-Message-State: AB4q+uH5s77Pc74bNS8fUeewroaQqKah6m7i29BFF+t11mMPHG8wDzhI
	CKIDwE6dTPEvFq76IGsoNQTiqWRax03RzSlPg1aXL4bA8nk1aSXrvJ4EWkPuYQ==
X-Gm-Gg: AZFdTZeLthHE7nugxyAnnIJFwCPsfLH6XowTGph2NhNXlQA8MJNA4wZs5usRkhUIhY3
	OQ9o8+hxhaQ+ay2AtsQbTMQwEVIysKyf22sEK5OK59X7012C61TTM7llGejU6+0GvuoiL/u93JA
	wG+OnOSVD6YWsc+ItJL95+oFa1+9mwabA8UfvsfSNCw5B6rQTJUCARhYPPuZHEpwvX35MbZza2l
	jqPS4KYfifVerq8dqZNYOmtl03NpeOobzlMsCoz8fhkcv6ETL0wu0g02is2OWUvqHqHP2zXK6tF
	yrOBYjUe1QK04vxU5c8I4uSKftZ8Fpal3Cf+yXfbhVztP2VcY9bBrstatVPhskmciKCGo4Q5ENQ
	DMTPWpdaAoyj2K8bVVWgEsV6mmDdmY19cGDONFd01GzEDyNKGBNa0/4waZvKh/GGHOJgYwzL1JI
	Wid6FMQQP/AMXPOEK3E4UHM8O1dvSC6p74RR1QTFM6VVbp1PGMybPDv2uJUUVAWlxQGbNCysYu2
	ntseERmHHra6KTKet6kXORyNu9TeRQoFWi4vcDM1kBlaNrLHYLWRjfWZwmdbAWWS84/rkZPybS7
	XLucTAGLhtexUjbPWNF33nDHoNsuGrdaa154bekH3Qc1CFA/ybtD3A1Rn7rV337imJRrzO+RtMc
	wWyE+upOkAHQNOxb28DfbwJH4RTr0Tih+jBWtnN4luN7HmMoTHSpzw4w=
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr1557235137.4.1796849451174;
        Wed, 09 Dec 2026 12:50:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 04/17] doc/functional-hog: Document mouse and discovery test cases
Date: Wed,  9 Dec 2026 15:50:24 -0500
Message-ID: <20261209205037.3312681-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe a HoG mouse sending input reports, and keyboard reports
received while the HID host is scanning for another device.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 67 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 5980f32575ad..fd5bf2ecfa81 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -203,3 +203,70 @@ test_hog[sci]
 	BR/EDR/LE 6.2 controller. With a kernel which only issues it as
 	central the test is marked as expected to fail, as the connection
 	rate is never changed.
+
+test_hog_mouse
+--------------
+
+:Setup: As above, with ``client/scripts/hog-mouse.bt`` on host1, which
+	registers the same HID Service as ``client/scripts/hog-device.bt``
+	but acting as a mouse:
+
+	- Report Map (0x2A4B): mouse with Report ID 1, i.e. 3 buttons and
+	  relative X, Y and wheel, 8 bits each.
+	- Report (0x2A4D), with a Report Reference descriptor (0x2908)
+	  ``01 01``, i.e. Report ID 1, Input Report.
+	- Advertising data with the HIDS UUID and the mouse appearance
+	  (0x03C2).
+
+:Steps: As steps 1 to 6 of test_hog[no-sci], then:
+
+	7. host1: ``gatt.select-attribute local
+	   /org/bluez/app/service0/chrc2``, then for each report
+	   ``gatt.write "<report>"``: ``00 10 00 00`` (move right),
+	   ``00 00 10 00`` (move down), ``01 00 00 00`` (left button
+	   pressed), ``00 00 00 00`` (released) and ``00 00 00 01``
+	   (wheel up).
+
+:Expected: As for test_hog[no-sci], except the appearance of host1 is
+	reported as mouse, then each report is notified to host0, in
+	order.
+
+test_hog_discovery
+------------------
+
+:Setup: Three hosts, as above, with a third host only advertising:
+
+	.. code-block::
+
+		+--------------------+       LE        +--------------------+
+		| host0              | --------------> | host1              |
+		| HID host           | <============== | hog-device.bt      |
+		| bluetoothctl       |                 | bluetoothctl       |
+		+--------------------+                 +--------------------+
+		          |
+		          |   LE scan     +--------------------+
+		          +-------------> | host2              |
+		                          | bluetoothctl       |
+		                          | advertise-         |
+		                          |  peripheral.bt     |
+		                          +--------------------+
+
+:Steps:
+	1. host0 pairs with host1 and enables the notifications of the
+	   Report, as in steps 1 to 6 of test_hog[no-sci].
+	2. host2: start `bluetoothctl` with
+	   ``client/scripts/advertise-peripheral.bt``.
+	3. host0: ``scan on``.
+	4. While host0 is scanning, host1 notifies the keyboard reports of
+	   test_hog[no-sci].
+	5. host0: ``scan off``.
+
+:Expected:
+	1. ``Device <host2 bdaddr>`` is reported on host0.
+	2. Each report is notified to host0, in order, while it is
+	   scanning.
+	3. host1 is still connected to host0 once scanning stops.
+
+:Notes: Checks discovery and HID traffic run at the same time, without
+	the connection to the HID device being dropped or its reports
+	lost.
-- 
2.56.1

