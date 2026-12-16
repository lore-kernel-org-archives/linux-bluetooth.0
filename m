Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388295;
	b=AZr25e6aWKq50nKXoqYV5XTmG4bq2U98x59PwdT63999POTj3lPOqDnIvGFmg46hzu+x
	 tcomAKFsICHPNPyq5jeb90Xy9WS/Xe9q23gFcP0oslIGlRo4jws6pXUvQ/7Qv372tCqfw
	 zEUDEXOYICEHyqBpsX/w631pxpW3vdLqd8Yw1bZguc/chvomEJ6sgZuXOKJb0cv4KL0Ip
	 7cuccyM1p/ppA960NZ16Oj3r0lgeUmPODBWPsN0/og+pLJMN9IoXYzw9e7WqUA9MjCr4j
	 Y8wm7zGUm0zDt29KLDHN0KuDeobN0XCftWz4QJEvJEBvPThCq/Qa1oXZknW2vE4QWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
	b=FOE63aSXCdDOjwqHovIJUABOvEsWJE8HowM+MdRqU3KhjVduDtIanWLmny2O49/R9MyH
	 CA7DEDSjZ/WCtGpRYEbCVmqL9KcRHdWukq1eTK2uK4bETbX+bGS80g0qEpxevPFpp8FoF
	 7gOyUDgEFc+gsTOqpr3fQEDopXlboVsNfOtgVrDNOK3Hc2vAsP8cBLG9SH0kuG6fhBB3g
	 RWgsJvBLxB8x7jaRJ5PZSvrI7J4AT/osZ7bb5utdFbvEWQPqDJz4Cks4abiw9qnNrN2cm
	 KbTfoV7UZK6wsbjUzUbEno7QOIFxuj0CQdE5r+GloBm0mDT7YQEkqYj+udp8SjphqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AtPnywA6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94085606A695
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94085606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AtPnywA6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCu92026068
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/jH5UBEP8at8zlx2yc4K+m
	YE6Pl+vD80MuCv5cFppIQ=; b=j+FmH35HEoUUjs0g7Lvs5cnqPmXG/JFpV5QuSP
	InT4MDkcTV53iLDTrPlyQslz20W7/WrCswIV9PFPJNSxNlrZDwTBWFrxYUG4Mr2f
	Ub+vuufyDhWuylbwYvV2CbgE8skPGpY0jEYqe5CdloWWSFQWIp7eJF1qArJfcf9s
	UUuioK3bikVizOuoH19WPF7pQZ83kf6jDyGtx/QWVnBrXBSqc1R6yQgQsFmOyFkh
	18G+OzT0+Yp50Gte3A8Q/w8wH87agukJl1O/3gzz8DILmr4GhV0ZymU0Pr6/RGMk
	zfhIRBiLV6nlnCIWQhAxvXdOKnLL5kohGbeTFi+uKbYpg6lQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4a4p8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:31:30 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-313c7315becso208996eec.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797388290; x=1797993090; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=AtPnywA699oaMKu97CIOwiPZXFt46OVuu4n4tdC848ov0u0orgdHqh55xUPPcMDK1g
         hF8WcXsLaMLwFjIwO4vQU8hMvpvxsIZPc1hTGrtiZDrb9oSDHdwzjq4p8LF4k3IeUCZu
         a69dJ2KlbPKxpS6XkqwzB7RMXtGoTWgNF3VWivTTyPK2dONR5p8oYAza2Zwgh2MT37cs
         o549bFN/BeeL4P2rc2UusW2DaLNlZ/aOHuBhNJDTdEwx6apkTWOlS3FXlW5XnDA9GHni
         8UsOyYd5yuMgdfpnuAqeRRwAkaVGML/k4yTCJEfK5O1aK4njAhSLpz6ftiGjdmiEpDDZ
         /6pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388290; x=1797993090;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=c3SP5iuWemWlz14KjCTIK5HYnqRIe5z3rhAF7cRNWZ1rng5scjX22wYQtbA7Vxa2H+
         KjVotsfdiY1dvIwX1lxpqMBbFUCFjg17b1KhVgDct7T4TVZ6fEJG2EIk8/qQN0SA7qu6
         gvrMHJ29nSuUVQ0HDRKD2hEDhK02pqM3ZT9rMqaluUT8z2h0SdJvBe+2T3l3amgGGl19
         3YbBn/3mT6GctOApKHHBVBHglZUJ/cooEUknN33HGTOhOx2eF147bCmSSEPsT6oWtJsn
         WH+Yta+u9O6E878SLwVF6s/Sz7oG9APwPeGvOIQshOUImB60Ij8VeL2f2LYw/Td4odtk
         O7Dw==
X-Forwarded-Encrypted: i=1; AL+hErEHqJF44YU7p4nNsJVsFHGWAKPQC+vLO/lB6uL0OFoumABNlEtgee2xaSegf2sxVt4WU6jJYoCvbgFYmkJ/RKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHger6AcudHGT1dlV4HXiRZD3db8Wtfa2HNue2kQNHQKTe5FVDQ
	LRbFUCw6dNYs8k0LWK4qNujlU7li8NXyhsxKvo/+FX5ugeS5XylzusqwcAhCFQJ+9ejJDDHhLlR
	9E9wBxmt5WB3H8/n6YDVUtpZZHswVFB1q1X+WGorxtCJ7WwhlWQmm2JzR05FF5pswiFx0bjo=
X-Gm-Gg: AZFdTZfPMUpBJdIEE7RxETcXgmZL48FKWjARMoxDRVDNiA26agpD3RMeTb+/fiaFlC7
	sdQ42fwn21RL8Edmmsm+0lIu7rTXIRKm0LVGBsh9yKRJBwXt5bEe3s7YqnQXGoQaU1f8E4G2xL+
	ftbb8sOK+I+Xh69Mv0Vn0HeEcVe8TzoUA9cR19gzeQo45vVknx8u3yY5tkTue5sjoqRVmMAfNYa
	u1i0EmZKXmYgbtCUYOwOoklHjwY3gwpMfBkTUSnpiXsuzB5FJ3NzFz795ToRQIvFHH45WZYwz0G
	tNzoTDPy56/L0P1o9X/axEfNF7QCife9bncTT9rJk+gAL2lztiIgMQJKCW7IvqnODEDY568vhzY
	XL/oNvob15ZuA9f6om6iUIL8jYAOKOWRk5IrPYQDlDdjd215fBOCICgL4NT9dH3y42UvncAqrFB
	Z06twAdQYSUzOtqA8zsO86LjvTiEGIwg==
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929974eec.0.1797388289725;
        Tue, 15 Dec 2026 18:31:29 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929819eec.0.1797388287204;
        Tue, 15 Dec 2026 18:31:27 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm8469164eec.7.2026.12.15.18.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:31:26 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:31:25 -0800
Subject: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPz3IWsC/yXMQQ5AMBCF4avIrDXRUsJVRGTUYCyQFpE07q5Yf
 nl5vwdHlslBFXmwdLLjdQmQcQRmwmUkwX0wqETlUkktBr7aadjaBBUKxNLkRaqzTiOEy2Yp7F+
 ubn67o5vJ7G8D7vsBhwP6THAAAAA=
X-Change-ID: 20261215-fix_hfp_0a2a-aa9c67354b5a
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, regressions@lists.linux.dev,
        Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX2YM7ScSXRlCo
 8ZwGiyDLR5kLWPUHivcBd9NnvNcMU7kb77JZiOgTVEZraOIa5C/BWaIJ0KdzmfwUKDHQfwX8mav
 m7T7M5alUzMuf/AjOFThqwA2h3OUQHw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfXzvWQK1q1ayPJ
 +lpVA+QHQNGG0WnKxBnJ4wBn59/pt6rWWNgSdiGhG6s7CDFXi1gr4iMpKrsbp8DbG6yWsIuI7RT
 1chrL9W14w/vgN41yGfkZwM0SQ2Ny5Dck0vIjzDl3kzb2kNmhKPXoDJ/DBx18dhhyk+i6+W9epf
 nXtIy1EVS78Jjfw45jFaUiWdSf1392+V0XokLBsLZBwsL3oRaY+tdWcC//aNZT5dOkeJqaheXpc
 gmGyUdbmPxmYAG6RmszzXytcOffqNiTfVJpqOSqo0JH9eitF9RZd5H6fXkEnsx9VO9wp6pLtWKt
 jTIfVzMh9b0NlgN2EidCfCXVmCsw8u2diE2sCuG8TUHz1dxn7qGeIGpJutJYDTEnahVil/mFrOT
 T4ix8AtAP8cfdwFgFnfB6qfx3tzoaxwJBLI2qJDE6ExZM5kUJN39LMVJ71amsSLb3royKY16YCc
 DwIM6ItvBcpakcGLJ6Q==
X-Proofpoint-ORIG-GUID: S2_FGCvVdEH_pgBlc1Huwau5TS3xfMUr
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21f802 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=VeEMSDxWN42OPQ_70g0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: S2_FGCvVdEH_pgBlc1Huwau5TS3xfMUr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

Broken HFP over HCI data path is also reported for the Intel btusb
controller 8087:0a2a

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but this controller rejects 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
controller.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Adam Reeve <adreeve@gmail.com>
Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..c92bd5eacf03 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -523,16 +523,17 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0043), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-fix_hfp_0a2a-aa9c67354b5a

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

