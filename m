Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561802;
	b=VoEg8B+YEIvaKQgbRiFfdE96aVREVTiGNFAAwkd38BKl0oTiU3+w65YtvSvLzD+xN2Lp
	 Y/8zcNwqtWrMQLw6qMYWImrb4wHONt31Pe8mZmZiOi0zcymiY6Z3WNKAWHEh+/LSS+2Pu
	 Vj3CFmAySuhg4qn6WxSDFS2jdBhv3pWo3puWSrgbtPQpb1Y4B3KPKUCS0X426V9Q7it6O
	 sM3GIoEakwx63Q1PqWVpBEIm6qvMBbTjjUamwf/3PKWlKGejaz2+7W2tbOp6JyQT8IJGs
	 OqoRq3020DmlzpCBkIjxW//0DIi3NpAclBxGfGvRoFKueRoisea6NwSspV2p4zNCImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WJPDVKtCLjmGwISlQ1h1ff3guvKWgBpCy+zKErdAtFA=;
	b=etx7k7Se+2VhZHfairXcwVeQ4Xsrbve2QifIT31TW7gDsySCSUyHNJJMhi9wvj2vOffw
	 q+Qp3tEE3snO/A2rFYD/aeMh/JID9+ydaWM4TUn3OfZFCytNv1rv7b7o+ItXN8b/ibArA
	 fkzm7a7OmgQPXpQpv98AJ79BoL+D82J4Ip1zfW+bdvV6EuaxmFJNsih02uX5lYFSLZcwZ
	 QiX6bKXt7qFbvuyg0B2SIYBqJcGS6mJ0rpym8BARIRKwos+cpIwxKx653Up1oog14isgL
	 o+fv9hxUuUjnj0LQBrrN/foIFwvezd8sKBjVAuLFyMlTzwMj5abyws6joEDMB2raMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CO3Q0pID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VO+A3fKO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381B4606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CO3Q0pID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VO+A3fKO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6CC2097182
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WJPDVKtCLjmGwISlQ1h1ff
	3guvKWgBpCy+zKErdAtFA=; b=CO3Q0pID4xc3ve4fvm4UyOtipBZXhX25eDbpPT
	6TscHUibQMlif9ccteGTNn0Dbz4i0YErNf/7eWVxy9FidYRKmwoOwXlPri2na8wv
	L/6JRI258YPgikrbBNms0eSt/49oK00q5TTWYo4uZkcpbyqyMNwrNnAbLkinMrOH
	/RQjeKe3cGVBBUD3eCXEbVNfIOSdJ41qVUy43UAiMv6O18VKT5RbSh33yg8hUB0k
	6gF5R1XkI0HQmPO5vZp8yf8rXcraWlS2aIvNxwQW0gWD5uBccN+/vBUDVwInZAX4
	SdI5ORqnha8m8ktLG9+1vPO2InggHf76OjIMpefln1+ruxTg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdununv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a603517dso175074eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561801; x=1798166601; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WJPDVKtCLjmGwISlQ1h1ff3guvKWgBpCy+zKErdAtFA=;
        b=VO+A3fKOy39ToLKkwMz7LAbg6mKpHrMoK67tIRH+1laLWV3rnGRYbMbYzk694Tc8bS
         KFy5poxxHrmFYLmmXeEwJBGtMAZgH4/0Rz2liKdbWiTLL31mktTzjtu/m+kaviOL4RoV
         y1i3f0sCHtTsaLmD2OV3KoGpCiB7kgga5p3+PW1kGKndSsGTevFMPU9k5aHX0Do2ES8Z
         tIon2fByfYJlcBwWynjBFOr4PVpiSF5W23RlYhG6yGrJCsIwraYj+gEaiifvFfX5Nd9u
         h2TwL/Lm+Q3l256HPy35cF/wWowuhuNLjr/WJmiGp9kEQzeWz65fUjdDTkrV8KzfAu8x
         okDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561801; x=1798166601;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WJPDVKtCLjmGwISlQ1h1ff3guvKWgBpCy+zKErdAtFA=;
        b=q4OqCvyHhZqEOoTufbTSdInIkan+rfWLIW3ZwRFUE8qXxny0Ph8BC00xWajLLXrUY7
         UMKV6OHtZmvfeseiXyhSKX9m/5lYiAFmlslz7meqU0p7lWcpP7fcmwP9qLN4H2WjBL90
         Y7nqnRrk+AXBwuQ3X+tsMzBg5se+lhhBSb4q5pFF7/f4JlRwHUO5q6RjUL/TTzAwJOkb
         fkhCMV5Te9EQhF8gXjUARQRpLIo10m0ZrFnbIk9MGo9F0y9X5Bd2mvYwyNoy8oaLG6H+
         iWFsz+TpUWnWBk+AF2Rro2XfwyXF18T+9JBgqkAZp8Ao+e6xQ/EmKqLYHp0iUbqmPI+3
         fmUg==
X-Gm-Message-State: AB4q+uEPZ52Kj6698my7ROH9tKzlVAh6AkqK18KlcpDa36oryoGx1R/F
	4nzv1yZt/yk646ZLVS8Cl4AsuhMsDCQquXvTf+MCGyl9RVLMe4ZHET+uLSn4eRQ/I+c3ICbj1Bk
	yl8TWhkRV7+ZKSurzLdTni2quxOD1PawTuneXpTtPE3SHLOizkeZ36vZAQFYFS12/8oiJdSMUCs
	Wjod8=
X-Gm-Gg: AZFdTZeiEhBTcQz2ZL957QoU/RHRwMXp+eSqBBzUAZwA2//ryuHZTQE54pBDN/5U5e+
	ojP2UuPODE+5R8O9knj/518OiS76SodQaU6CXgjrX0krEz6/jnVvkjX/BlN/yLmN9grhcI1ZH7L
	BG9k33ejXBAYyA6JZ/rB2P7wobkBAonimBztO69vDhjidmqZ8I6atlX5XHlvfG6Y/n1wjkSU1lK
	i+hUF791WZqEm5PH6y8Re+VCcSchU6uf1Uuxim7g2tGqF90KaGGasGL43G4zxdBN8Q+3w7Vmhtx
	fkE1cAla3NkxokOe7JV9zxjeYqVsyuSl9qW+ru2ZLNCn77jwR91dpead6Rs4rwZtcm5kd4JjKMV
	m64A3NVM6agCoOBw4wYYL9nIK75VX+I0rctAwsIA3FaWCQ6ulwD+1FtpSMPG1rDK3u+aUZq/nXV
	wECepT+2NSduruF5HqPYqQQfMl5AgSHQ==
X-Received: by 2002:a05:7023:c9c7:10b0:1bb:4ee3:95b7 with SMTP id a92af1059eb24-1bc07b6dc6fmr5023437c88.1.1797561800162;
        Thu, 17 Dec 2026 18:43:20 -0800 (PST)
X-Received: by 2002:a05:7023:c9c7:10b0:1bb:4ee3:95b7 with SMTP id a92af1059eb24-1bc07b6dc6fmr5023416c88.1.1797561799481;
        Thu, 17 Dec 2026 18:43:19 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm21637543c88.6.2026.12.17.18.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:43:18 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH bluez v4 0/2] tools/test-runner: Add optional log path to
 -d and fix --emulator
Date: Thu, 17 Dec 2026 18:43:16 -0800
Message-Id: <20261217-tr_vs-v4-0-b0d2fa9a6dc7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMSdJGsC/3WN0QrCIBSGX2V4nUPP1Laueo+IMHXNaFm6STX27
 tmiiKibA//h/75/QMF4awJaZAPyJtpg3TEFNsuQauRxZ7DVKSMgICgQhju/iQFzUlcl08CZUih
 1T97U9jJ5Vmh76M0NrZ/v0G/3RnUPx6PY2NA5f532Ip3qX+pIMcWFNgC0rkRZ8aULIT/38qBc2
 +bpTOoIHzAlLxgSrEAzIclcQ6X/wMUn/F4uMMFKcwkgS8GZ+AGP43gHNrUmODQBAAA=
X-Change-ID: 20261204-tr_vs-50f984d254cc
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX70ZEAaiMi8u4
 LV2M7To9PxgTdTmEEsZksGwKOTOSuL7dezTEts2so7tn/KMEDoZobmCRgvj+Ihp6LyiCXIcxBzO
 JaBU6ZqLjnk5xW3C8Z7FcxwIvCkHy+c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX0Nolo9bOkB/X
 wimPxTaUQnh6ABmiH5b5yzTHKSmzjJ5t7cbAKnYuHNBDFoVVdamEGS8mvbsGcEmoRFGFZ1Niudd
 /tAkoMKSiDj97ekl1hWqaXoBv0Ox3PmrSOlyCkCIwceOz4OJwhvTc1ZXkZYWYacSYsmWLrmnBC9
 w0RWB3jlD0qjRMIkvsJF9KJ4/IMd3xo1t+mu5GC2hv6rV1iy1WyUK18gDrZQM29D8vekHkJVHI1
 zSFK/L9phdwuTrmnBShD3Nc8qoMOir4nnKNECKlZ7/WwwRVIZCnzIIuvgnUJkQDrURwGgKSQ/wE
 i7HsGTk6b71feaM1JPB8InRdnd6lsubEBo4bRNdjST7/y17GIH6PNSXnkQCmCfsK0rZLL70w0IP
 WMJf9l2CRA9iO3rBQxmCrloI78VohLq8tOHXZ5ZH1u8wU8Cg/qaNvuXqcxG6NDusTEeA2ZknvkR
 KusJygrpw7EdOwX626A==
X-Proofpoint-GUID: RcPpj3OaiPTzY4AseSGiglve-pnISze1
X-Proofpoint-ORIG-GUID: RcPpj3OaiPTzY4AseSGiglve-pnISze1
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b249dc9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=Ea3d0LL58sBmQf1YxbMA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180010

Hi Luiz,

Patch 1 implements your suggestion from our earlier discussion [1]:

  tools/test-runner -d[log_path] ... -- client/bluetoothctl

If log_path is given, bluetoothd's logs are written to that file on
the host instead of being omitted.

Could you take a look when you get a chance, and let me know if you
have any further comments?

[1] https://lore.kernel.org/all/CABBYNZ+oVaMvVEr8Kpg+tzuJSYXqUFwLXa8fdS33zqmowqb3zg@mail.gmail.com

---
Changes in v4:
- Ignore potential DAEMONLOG=1 in the test command (Sashiko)
- Link to v3: https://patch.msgid.link/20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com

Changes in v3:
- Add patch 2 to fix the argument requirement of --emulator
- Link to v2: https://patch.msgid.link/20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com

Changes in v2:
- No code change, add a link to the earlier discussion
- Link to v1: https://patch.msgid.link/20261204-tr_vs-v1-1-3de221f96895@oss.qualcomm.com

---
Zijun Hu (2):
      tools/test-runner: Add optional log path to -d for QEMU
      tools/test-runner: Fix argument requirement of --emulator

 doc/test-runner.rst |  17 +++++++-
 tools/test-runner.c | 118 ++++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 126 insertions(+), 9 deletions(-)
---
base-commit: 7ee714ce58a25b5c350294d80d34b7428ac50706
change-id: 20261204-tr_vs-50f984d254cc

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

