Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967068;
	b=fm/6stHrljU+YnJwunShTySKxyae4gU+DIOQpp0zwf9rqYvlIagyUJ/eD8GDrmaToOHt
	 ZjbK3N/IlfdZa5yLiaeDw9tK0aIBJ9GIIpZh8iRhNRQxrxzm5LiGh8sbtO9LOXkH5wI+N
	 3xiWqipZBTUL8hPXirou7tJz8H9AXEY8lVkRp+qDsTX1dcWidk6clii/T2zrySyWyfxKl
	 otin399dsj1Fz+TZPJe1LkxTyCvSMT76G9oFfTiQhx44Rc9sNUezN0HpkK/6YmohWX5RU
	 +Mz5fjKEbT+zokHNRxM7jb+bC8d1+y74Uq6noTj4Pg+G9XA0REq3EKG0UHrtne+IH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
	b=4NHD8wMzLmjjvi4wBEsFn5cjNBl8dJrl3RKhGTRgSwnsjzvAhitRqWQUIYQcse4TJsZM
	 44gJkjWNNR0zalAGHFXuV73tg8GSQpFwWXA5FPOVomwWh1NDO2B4kt9LG2VkPf6gpiiPV
	 +Qrog/SYgz74jRhBYmjX2r8qOQMq3GGRdEGyXYx2L88hbh+RevP/Bw2nIRw9JP/k+Q2iN
	 E9PRe0KCdcS76A+C5XmYJjUIWnVrS1BcFrb6uDtaYYlNEKeehrDHivCSkt4M5JMgVnNmh
	 PkvZRjEIZ6DE4qj4niwb07BXFZlCmq0pQJxH2NDVeimjsXjXsbp/hb+YsvDTDdi65cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E85606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E85606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXkIsAm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uPWN3343356
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTiTg8v9JduacEqYyzNpcT
	6WJXS2Ce17DMX3zpr0zgY=; b=MhRalblPUmafDCTFeRTQc69QvgS3jwIJImMcVV
	PTICflSvI5xVeSkhU1MypQ8RooXgoXFwKFuLIzAQ0W0PRbcpGLy5eEebCnJ07+7d
	WF93CcNaISwqG215rDL2ufWxCW1mJoIm+iZTgcTMVvnNWMGNA0qaPIZqHwvu+McD
	0WEE62q2ieBHjpQ2K546cG4p2t8PkwS3RAVyTNb97qR0EDFatNH4mrtQdhc80lUd
	OhtUHsaNiwU6yAf/IxECxgD75onnpxHwgNu/ydRbiA8MIUTBC2miSPxyjO7oJ0sy
	KV5+AUfkb65nFWCY73o8cBtysKdTGFuVDOKmXUl43CSYSb2w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16bth2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5cc4ec4d4so100533a91.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967067; x=1797571867; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=GlXkIsAmlqdJV17l5/L9jOaYbG1S7I9dz8NNT3eNFM3AgVPZuWJ3Ah/V/b6HSKKur1
         8fC4Uebq7rZwWO9PtfOPlg7L5f7f7y1QdKOci9U+56VvslzTH80U/ZCRebOdrCII1Y1P
         dch+qzKZ0r+yOx3jiRjNgzGyqp45j0q/Jjxsc8dX43ptZFq9ZoHaoA/C7+HAzZFc/oql
         eE95zYJd9JpTdmsKgiPXU48wwO7dkjDD08w3DlJHreonssNplciQSkIAeOFMEdgJL4AX
         jsyoFnk2yEhzlfKirCTTmnfA0thtJloc814MUT2iZHOH6s39LUoXBhv0To5d6meT3kvT
         rrog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967067; x=1797571867;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=hbypJuYDq24oB9FfTbu/KGWGVx+SNL0JZ5pEsJzXL3uPWwkX3r8fszJnexnbrlFiyw
         I+YXag/g6mq+lStUYncLT09z5ulxPjRKB7WArT6NYrsoWKQTJixE9MZwNM/OnCLij+hO
         60PV0AT945LZ08RWZ8PjHu5sMGYrjd3qgQMKepMezArr5Bm9sncqsYWa7HG7H251RsGF
         0ftKyRPEcXYXRqrukk76Sq7QBi/M6PiVWNdUaUWbwt9mSbJlOeNxvdK47Ai9GMBsKyI7
         9cf9Sf1mKL1FDZFdjPci5/As/RplLJXjqy2HeSDpQxNmQU0hCBya9xuQZCJgF5KzyReY
         rZXg==
X-Forwarded-Encrypted: i=1; AL+hErE8yL8MbmPzES29HcS+kUzJbY94ItJrp66/Hq4W4reA6bFgCUvFdJIjmCo7oi7VWdC+P1yUB1M946EuoPTa1sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhW6UWzXSzUXcldMK9dmFtXO6U6YLwm2/oGJlKaJJOuY4n2fP8
	6Lry3mNxLcEvPNk5q6E6pbULqr3VUYhNIAEXujM1pBgoVC7S20Ll2mXscFRTRxwLLArQPUit8l8
	1JF0U45CB9UOTQMq0HsIszUO4Gp5Ruf+vTJ52xRhWDaBDy1jOsFisZfDqd0/907qdGqf1AUo=
X-Gm-Gg: AZFdTZd5VELVbbpN+qGyq0UTnwW70DOtHxt228GxOibaeXm39rWSlgmitC31iuMAcfz
	ULHKGMCaj04jVWLgRWM5didANfh15FrxREekn4uAnnMxJznBw6iWq/o+MNxV5vRZ2WDVmYKLzpe
	vgP0yO/GCZ4vDoBev/EsFWTS+CmGONBeFLzxS3i+hBmT4VvvYYulevR7lVSmtMjT3eSeQVECNoN
	7BgOI2t9ovfpUGjtZ2lAbUOdO/m+njvXUKIWdrkXHDW7Ftnwc59E9LrTHinN5PlW62poq2QaGXp
	OwcPjGvF9zGEL4D2xyB0u5//rjdiOzyVF28TFl4pyxHuOoOkQe44Oky0+csqul3TOB98ukTwL5O
	LYxMTR47FvRXUZKro+YPjPtsKU0Tvx7v45H7JWtNsRRdLGB/4xXw0DTAfkWuEVokqFSq6ZdB9q1
	AaqKceZD9HjO5fmRBYlCjR
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735575ad.0.1796967066699;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735255ad.0.1796967066273;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:05 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Thu, 10 Dec 2026 21:31:02 -0800
Message-Id: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaKG2sC/yXM3wpAMBQH4FfRubbalhZeRZLtnHFcoA0peXfD5
 dfvzwWRAlOEOrsg0MGRlzlB5Rm4sZ8HEozJoKU2SstKeD670a8CqwKtQ2mwVJDaa6AUfU9N+zv
 udiK3vXO47wcM4Gg6awAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXy2BmS2nihRo4
 WSDdwvgfr3dYR3OQdsg49rkJAij0rLsbluuC9ZXd7Nnadwl8sclQJg+bgklMULE4cHhpiuZv3hO
 fTNw5qEnGlHz6W5C7WbtWfOeLOYxCpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX0EZwpYdPv01F
 3lhficoIMMkr5v0Dk45y40jYz9hucJ6H/qxgIsx7t3b6u0lHRxUil1DMnySv2fRpYb+wQr3JzL2
 E5PLRXs2rY42ZimkHYnF/XtPlD+PCmPfwZlKT6z/UyD1o78rY935g+CG2mkiFgtP36xdn03MRsh
 tCHrmaRWmGKbpnQYDDLp+l8Ma4AdVFeqxhHDa28Ob0vgEMRm2elisrvqFRccWHqJ7icyya67dy2
 MGUYiKBTibUl80esrVIzxByRLFgBohStKpTcbI7XrZtDZVR0eJdOr2ZiOrAxdpnYXBVlM7Mxblb
 TvVwa/dc+aKdFCMiuiYGE7Q8SvMuDky1yvx0EmbVr/IgtB7oA8VwffQAulqIW7hJ648XXMa1HMZ
 DkM0O05czoAGaVfhRS10AjuRgjpkF9lrRgTR4JF0UESb+LcYn66YsjGxqkhWSKbHQKpxu1N4yFl
 BsFfm3a7LpqpPgvj1AQ==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b8a9b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Wo8ZT-hw9m-wPg1CAPUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: HQxqCamx5IjE7tFsCDIR_Ccfl3TdA2bn
X-Proofpoint-ORIG-GUID: HQxqCamx5IjE7tFsCDIR_Ccfl3TdA2bn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to Intel btusb controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  2 ++
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

