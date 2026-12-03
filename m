Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276725;
	b=QzDlRMJ1u5l4i5NvkgnhbK8jDgCBM72yz+Iy/LM9/NvVtkUBQ2g2GAbWlEhCX3yTtwHO
	 6z6uX1P6gn3Rbidsf2QQwRqXpT5ljZO1CBjhYQTLInxoMTGVCn4ICmGNFQhvuuVcn3NyN
	 QWRmBvKv/vJrEN1t6p1UEyRKeTjr8UGA268hKBtqLOAu/0sw7iHd4Ajc3k7mTP1ItOMes
	 9h+7YOirUU2cdGxJ9j51cyRYYa3TkvsE/jfr1pLdkHlLbJnmnx16EKSjM12fek7tu8qim
	 BahgM//lqkXBUt3baQGh7x3F+Y88gLfbP0Xeux7IJZ/43Md12OALHZNRhMFx6b4Aqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i4CKT73pVQn06An/LIyhSA2B1wjTxF38bLdHU/t/7tM=;
	b=vHdF47OYEc+yJSavTX8UaYjtovoc6GLNto95DIGVxdhBt4O8IZwg9NZAccIjpkAU0zU3
	 0l0QGSJroFilFSEvQ7WZi3RIKUxt28/toz9z8ucX6XDPqWeZ50025iBIunpPmdXg2brHf
	 Z+sKAtl4ffxJ8u+oixuy6ia2GipcHO0bbue7U8iWoshLvhgCHpIcWE7JRe79GR25sezzM
	 WWVJ1t19am3/cBCdFDLzSjZudcQbMBtpEcVh+OT3duq79vcLdQy3skaaOGC7RWeGGs3YF
	 fNtdS9QlR8dDgCFGwka0ma192u3SJL1AtfWGZRvP1F4+O0niudkSkFv9N8RCTQsHwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mgRAW//z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BkkjvN5S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BD2606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 05:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mgRAW//z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BkkjvN5S
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336AIS2090252
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 05:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=i4CKT73pVQn06An/LIyhSA
	2B1wjTxF38bLdHU/t/7tM=; b=mgRAW//zjcy6mlv0pqDrrJKQGlNhmMXKpfxrtt
	VfczjSjZzN7IIUGqgO0GYj036qfUKNIIcG80q57GayZhxRIZNxYfbR1f0oZWoyyz
	/T5Oi47XvnZ/LsJPlaXXesynIscdORFKVF1MSj3Z/JyrHzcLQQUUcvcSFqBSTO7n
	1nE4a6K17rqOcYnyok1t6qpabC0OBdPxyLO6T5BKRC2K1wLo54ZPC99yBwLz+0Op
	Nte9TdMeP7EdYeNRUUEVLN1pC7zSlkpQCWxdwXTcbWLJJCzmWsj2sixXu1YpBgxh
	BYEYojFpEzn1jy/TM2UOQfNXfWbcYnmosGzGRhWpm+EVUvzg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a45bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 05:45:23 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4414fb77b6aso799681fac.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 21:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276723; x=1796881523; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i4CKT73pVQn06An/LIyhSA2B1wjTxF38bLdHU/t/7tM=;
        b=BkkjvN5S6MEsdtjZMjXXeTzpFimHbrVPgzqEQkiZQXAOI8sKGCjM1bgz26ma4g1fQt
         NmAqyXX0cEKOoCshXWOOtJiZQj+02bZg6yd22fcd5AlgM7THsOjEHO2DdoOUXurMbVUX
         2O2jftC5mEwL+EjRbcpSJKGzF7pUkMxM9BYKqN61Ddm+GMy7vpgxcc9qW7eoNt1N9Mhh
         wqDaMP2flsUaqyLtAbS7idDxjyTWARfCSfdxsg5lvl8YKhRV9qvd2VdQ+z7OZcI+5QeY
         EyeGuWS/6hXrf1vgX17TpOuY/Vcoy2/NUVY2Es/CNFDARhrWlrtCMUIvcOga4+s55x0V
         Ix2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276723; x=1796881523;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i4CKT73pVQn06An/LIyhSA2B1wjTxF38bLdHU/t/7tM=;
        b=a6T9wBegBQEYWOOTL6/LPmQd8wDMZU5jDwPP7HfeI2V+k2esUvuqL1OEy1FwJHycEa
         yGA0j+gli2KaDwsI3qBIDBYWyg+l2pcG0KMk3u3qKk0GzUY/c0L3AM/RRhIVnIzfD1id
         LbRr8fIQSERqSg0KFEZy5D95t5+GEa9T+5QHfb3fHeHHZhmWH1uTiUgWL2cYsxvnjn5u
         xDxYkBmqjIJoxaNEtQpG316LMtgvtyWr9oorT7Jz0/fgpOvXJUqXKXLsWIcXnz3WKVdQ
         yzClYNRgteFQsMINaVre+Dox5aOJs7QTGjYBC7hG1Xyb9xChi5HE6Gh+5XPSE4gw3O6T
         i9Hg==
X-Gm-Message-State: APuU4Z9Ugw6l553PC5FesRzREhB5rvQsKEeS2uVkq65q5Y0G67QZUoam
	ti4C1O9Xxm/aOaGXMz32tkMHQ/vdnJVp7OFtWPF8bFVRjPcof3Dyg71k1Mhv4BnMBrXHNJwoR3q
	wPH70+Lv3kZk6YVI7croN3IggBphDnOVO1W4ZmuJ3pWqYLpnOMwf9WPv4eRPRgR46tyL+BFfb4N
	9y/Xo=
X-Gm-Gg: AZFdTZdwbs1vgiZX+r+haX9gRi98XFx/TWXagMDRcMiI3aNlIlusyZmqpebiL5qssJy
	78WIxEfTwEcq6BVvlXLny8M7HmxDN6yCLS9nCC9PBFwDo1iXziVHSYMyRxbXw0kTpAewmdIy/rv
	FSrYdjNEFXODCW6VfCH34K2GEsMGBNZ+FOAnD5SWJA9D6ovzlQDIAp/lMuQke6GlzDVBP1eAaXK
	KG4bBt+tpdZhNYdLK36FUX7XACbbwbcwRSOc4t6sWTH6BDxJ1Z3e0rh9pnVCXxzV8K2+M3rkmL5
	HYtWDKjNwa6TAFBnHomxx2elPcih70uQ336+Mb7l+oMpdbnXvBlWGzJOYjPbusWJ2xxItk27mKV
	17mBpfCaE5+j/CSfvs5wh2qA/M4i4RulAlas1qpSTVQHLUQWVxP55Rh9TyC0dsnSHXxN2fPTWD/
	r3sm/IhIuOItn6ZEjctwI=
X-Received: by 2002:a05:687c:2357:20b0:4ad:5f41:5257 with SMTP id 586e51a60fabf-4e14e942bc3mr510102fac.4.1796276723032;
        Wed, 02 Dec 2026 21:45:23 -0800 (PST)
X-Received: by 2002:a05:687c:2357:20b0:4ad:5f41:5257 with SMTP id 586e51a60fabf-4e14e942bc3mr510096fac.4.1796276722623;
        Wed, 02 Dec 2026 21:45:22 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc6108104esm36587189fac.14.2026.12.02.21.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:45:21 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:45:18 -0800
Subject: [PATCH DO NOT MERGE] Bluetooth: hci_qca: Detect QCC2072 on WCN7850
 M.2 slot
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
Message-Id: <20261202-gly_hmt_clg-v1-1-894499b77db1@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAO0BEWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnlMZn5FbEp+ck66bbGqQbGFuaGRkbJSqBNRRUJSallkBNi1aycV
 fwc8/RMHXNcjdVSkWIltcmpSVmlwCMlCpthYA+4EEGX0AAAA=
X-Change-ID: 20261202-gly_hmt_clg-c50c8712232e
To: linux-bluetooth@vger.kernel.org
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: PPtEnm4ji5EWBMP8Uk6THSTANzNnwc_2
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1101f3 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=puAeNMBkP4rPmmdnZTAA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX38rX/T8Sn7PW
 nJqKcW/m0c7aObYRp3ajGtN0raW05miFDZfolh+Jrq5ALxqs8Sj4I+jZqPsKLLtUpJnFbMlLLX1
 7B1QEykEW3YEO4Cq7nQ0ae88vg4W90Q3ZnI/9o1qKv/HHpXemg/ApNrcedtYnaMlo3XOjkoBfl2
 i5q+zu25HG6jVzl0mEbCVMh+4DgVIRfZ4qB8miViap6NnwngKnwhds8BEPr93h06oYlbz4RTRbi
 ybWRWvWLzok6bBDbT1amwREEHTY+/MH0o8HiecKkxAF4IBQsj8PMS+owB+MZeO3y+oSPYum3P/r
 OS2BObMZATl9MFSm0UO4vvZOvnWdECs36n3RDdH7n7s0RIVPBqlHrRaXhhIImvh+oGGVQtXGw89
 VMvpM12OwRpeE2FMpiT8FhfipzXW/3OroYIJKhEPZtfSneLbXK+hDuz9AqPzPNVNjWM4eAHcF1+
 2sE/Vho8qvmBfYQjMjA==
X-Proofpoint-GUID: PPtEnm4ji5EWBMP8Uk6THSTANzNnwc_2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX/a/2xVxNFWPu
 6T/U692/Z/FY82za62F5exgHRshrQH3kCHeeX3H+z9rLZsBmcRfjNCLde8iC7n6AVlwt45mHdza
 e/bdDiAiu9J8HVbsBPalU1nFthBGOQM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

Glymur CRD attaches WCN7850 by default, but sometimes a QCC2072 M.2
card is inserted into the same slot, so QCC2072 BT is not working due
to the wrong BTSOC type.

Fix by correcting the BTSOC type according to the BTSOC version.

CRs-Fixed: 4767055
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Not for merge: board-specific hack for Glymur CRD with a QCC2072 M.2
card in the WCN7850 slot.
---
 drivers/bluetooth/hci_qca.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index d51db761f5a6..a759a7059a2a 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2031,16 +2031,24 @@ static int qca_setup(struct hci_uart *hu)
 		if (ret)
 			goto out;
 		break;
 
 	default:
 		qca_set_speed(hu, QCA_INIT_SPEED);
 	}
 
+	if (soc_type == QCA_WCN7850 && le32_to_cpu(ver.product_id) == 0x20) {
+		if (qcadev)
+			qcadev->btsoc_type = QCA_QCC2072;
+		soc_type = QCA_QCC2072;
+		soc_name = "qcc2072";
+		bt_dev_info(hdev, "Correct BTSOC to %s", soc_name);
+	}
+
 	/* Setup user speed if needed */
 	speed = qca_get_speed(hu, QCA_OPER_SPEED);
 	if (speed) {
 		ret = qca_set_speed(hu, QCA_OPER_SPEED);
 		if (ret)
 			goto out;
 
 		qca_baudrate = qca_get_baudrate_value(speed);

---
base-commit: 738af1958d2e7205008ca818352199ae8e454509
change-id: 20261202-gly_hmt_clg-c50c8712232e

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

