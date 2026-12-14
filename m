Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248581;
	b=JFqDjS/nmkc94KdT1LrnBrT6p8YuEu0mr2WU5wgYureAvWLojspaXTSyb8BCT71BlNXG
	 lGhXkTLEurR3OFgShlYwWe7BNhWHVo73cG+eDTF1RcmIIdpNQG2A4mTmHP/ByV2F3lJ9S
	 WPlCUv5YM+uufyF/3ZLPYszPUrx7OQ3JdEVxUjl1KTxPFV/RHDWc4JkeItUAp5TOY47qT
	 ZOrI3rftjVqb843z9I/9qt3iLdHo+UxJvcXDuRH5IdrDJuC/1SOUmoR6hlj9xUSihu6gk
	 WOqTz+h6+d15n9KZiBdrVh75AJY9MihzYvZBlHvtpbPV3TkbSThvaxpvUp9qF6viJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0hfdvhcdTPYcIN48GBwnoALWBCvvvliMT6dIetP14nw=;
	b=4gJ2K4DolScmHDBVH52xlJwwTFuogFn8nA3zGRsHN619BlAUZckgaeU6mgJlvsUVmPvs
	 VJeVQEoApPgUpDz/L2VcwvNDto+xHLdGNsgCpnaRkTUaZ7YaXeCZA4/MASAEmX9bH+VXr
	 X5aMCzCuab2ItrCGgxr5w2ABN3eOICFtQ8OnIWEHXTsLCZSoiTrc9IC4pKIZCzdFU9Wir
	 dgsfQYSOFUGHRbo2TvxxkhxF7lr9v0l58s/GCfTvqIuGlfjs1rJhQ5T7Ui+UtyugkGtTB
	 xycdHY57qoxx8v5QkARDZe8sv9b4T61fcmkAlY6zIVBt3jAJmxipqJ3TuBj0sCNQBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqvUvUOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWP0+uTg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794CD606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqvUvUOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWP0+uTg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEsu1079019
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0hfdvhcdTPYcIN48GBwnoA
	LWBCvvvliMT6dIetP14nw=; b=DqvUvUOdh+66E7xyfv4gnM/rZuSUYjX3s6rJg5
	zBOmNAeqoYcw+izXuqpP981KeSYvtl60uX7ErHbGZgPQUBeOkiOll7+733m6XVWx
	ZGUL2R0ulgzeqPLKqmJRHFwRuSmiZeZSaxttRCKFhqzWRVnEZOHJ8hKRxyBzJ6le
	grDedTnfa6nZ1uKy2KbVLOQDtTbM2rcBljX5aGkmmCRx5cVYH3+tYty8Kn+/W+57
	RAMYOJJMof6tkDPxoDsez+GH9Ge0kMU5wKnJ1pWsW3rDKeVn/Pg8GmrIaAGMk9i5
	FVEnYgOx+oG6bOpi/CN9D1EuvFFgMTuborABLoitpbiQfBwQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr4eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3024bd34dso117026b3a.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248580; x=1797853380; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0hfdvhcdTPYcIN48GBwnoALWBCvvvliMT6dIetP14nw=;
        b=WWP0+uTgibi6TkIBq7uGRYW/VMj1vcfkjewT8S0ThMte+2OZSsMWL4t95liELg8tw8
         pSCiwt5FCjOPbxoA1rvjdXloCPJuvw339wERCWEozsMZyw6ZJib/GHiN6hpOa+ix2v7G
         2jrTJBndMyLY5tcauoOvjKilbqq+6BICTylMXUPQE0uDjcOO8Hf+QVVGtDHK2YBMqk9F
         oXQec1rLj1xdZEi82M7Wsk8yNMwbnTngJ9Hbf4qh7mlZWD3nmT0Q4KtoyJUePtxGEn19
         U1O3H+N/XWwFDvUb0sV7IG8r/AorJpjFhe9NxpyseDqGCQkv3E6r/HRCgLJ/dh6IVlAp
         2l1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248580; x=1797853380;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0hfdvhcdTPYcIN48GBwnoALWBCvvvliMT6dIetP14nw=;
        b=fB5wV+Z+F+/eJXtoHarUEhoQ6PrgimygW6epyOjtSIFE1dwigpKZVynI0m1UXYxMp6
         Lf8ThDGJ3FiA/74bX20fFvT1JGIjSdEUG9vAwdWoy/3wqTpE2XV+03HgVzE5dLs55X9A
         nOrGu3qvoOA/Sa70+RwmVr/mSsTu9ulELIuxdHhSR/dRHJ462fLj7vXy7Z0fgY08ZPUy
         z5f/TqmxW4v+dAWJi9LH+tBWsu+aCov+OhpNLAITyEURvp9/4EDiqS8uR7mLatA6R7S4
         cFY2WWjoe7FX4cddASUg05RPN9E4BXgnLqDHb7rZ/1mdrD1L0iSFIBp0Iw/VtkjAiK7J
         wZdQ==
X-Gm-Message-State: APuU4Z8DT7zumt5NRSqbzEXj3JU1GprSY8MblLZOluPDdlR5/51B7zxx
	Uaa58XuGDe8naalqWwM2Hgn7uVSe6lOjoB7RjVHT/opHo5wp89veOTMa1iWj5MNgO756RKoXDbU
	mnyrwqKoabA9ZeE45f3QesUo+Pgr/nJ8FfjzpVOFy5CxcyUYP99J/a8oeul8rmmPSZLxpmys=
X-Gm-Gg: AZFdTZdZ2LMykVE9FJAHf1fVIenUh4Z3As7NuXSy+scM6rgj14/86byaUcjgH5fTWS5
	QgBspdNelGSEVLxAmefck66lNhrg3E2UqOFF4ZhF1xwlLfjUQFlTOxfQ9AMXCMPNY+2NOdxbg4s
	UYKORCWx59ACzSFL2jMK1YLzxluJ4tKzpFWw6fp7IL0lCl6naB5RdOcVql97LG7tdgB4xAwcfZM
	P08ZJL1HdoUP2EmPSBk6P/DCpaR6BFeGD6Ia9GESgBUk5q7kM9X+DYsBVaRZ4z+drMR9D/YwUt1
	B7Vij23N+EqmKu3kVrRCd6OcNf4SMA1tOOCpU8YO5Xi9neN+yRMPaPaiG2ZhuPvC4/wtrxwTbAd
	fxB1UOsHLbH32Kf+a/3H7/po4Ka0UQlprvBGGZ9MVQOcWUM14AWc4l/sluDhQtNGVEGtueeBOFX
	M6eMappItLBUyrdA4L9Kk=
X-Received: by 2002:a05:6a21:626:b0:3fa:c9d8:658f with SMTP id adf61e73a8af0-422b6189267mr6624249637.2.1797248579808;
        Mon, 14 Dec 2026 03:42:59 -0800 (PST)
X-Received: by 2002:a05:6a21:626:b0:3fa:c9d8:658f with SMTP id adf61e73a8af0-422b6189267mr6624206637.2.1797248579051;
        Mon, 14 Dec 2026 03:42:59 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm21992249c88.9.2026.12.14.03.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:42:58 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH bluez v3 0/2] tools/test-runner: Add optional log path to
 -d and fix --emulator
Date: Mon, 14 Dec 2026 03:42:51 -0800
Message-Id: <20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADvWH2sC/22N0Q6CIBSGX8VxHQ6OaNJV79FaU8CkqRQoq5zvH
 tLaWuvmbP+///vOjJyyWjm0S2ZklddOmyGEbJMg0VbDWWEtQ0ZAoKBAGB7tyTuck4aXTELOhEB
 he7Wq0ffoOaC6m9QTHd+1m+qLEuPqWIetdqOxj/jP0zj/UXuKKc6kAqANL0qe741z6W2qOmH6P
 g0nqj18wZR8YAiwAMmKimwlcPkHXpblBdZhaNP3AAAA
X-Change-ID: 20261204-tr_vs-50f984d254cc
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX9/QeGPiGVHPw
 t0ZkUT/bWCNLiEnfsTQsS2tclf7e1r6rlpWzHnWpwrVV4XBy2E8hM98cJXnctr7e+bmwuoi8JFp
 WnMYDu/Eld89x7erFzSycmXX7Adg0ZdHNN/sEWYZhVHmJ9tiB3h1BlwUXFw1tACjcggovVQJ5nv
 2zMT0a6wZHBw3YBG2YaLDJEjaBipBa/xnMIDFttLLRoDjXiwwBGD+UueMJnzDzWHaZKUgIwmLqU
 dfywwfrNZO9z0BwMYYzoQcC2mWVf392yqf6DM7zT9pz7q1YHnKBSZ3xn4RW18Z96C8bc5LNvBLt
 AQOJyjjYuLbFrfuAfwhcc1+PrP5LmLm8+VO/mNmDX9cfZcSR1fLMz2L5WYfUPlS04vmuEdJs+RF
 U/ARvxW0UquFT7a198poyxJG8x8A7EZzMwt9EJ6+fx8OcSXnO+JavfDdLWSqdLtaQ3u06C+i3q6
 7+xzC6F7klaVcmsP4sg==
X-Proofpoint-GUID: AAmQoe48H89UPbL7TaqZ52jSkg2Zmy-O
X-Proofpoint-ORIG-GUID: AAmQoe48H89UPbL7TaqZ52jSkg2Zmy-O
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd644 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=Ea3d0LL58sBmQf1YxbMA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfXzJvUDwnanS90
 rD2JPssckLwRtumg7KKMwL5UYPaemDxiQj9SsrSh4t7DbRRLH5V0V0ltSiVPcZt77ElmRBSKO01
 opr326TXqnFSjR2/e4NxB6Aq2Z1XGJE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140046

Hi Luiz,

Patch 1 implements your suggestion from our earlier discussion [1]:

  tools/test-runner -d[log_path] ... -- client/bluetoothctl

If log_path is given, bluetoothd's logs are written to that file on
the host instead of being omitted.

Could you take a look when you get a chance, and let me know if you
have any further comments?

[1] https://lore.kernel.org/all/CABBYNZ+oVaMvVEr8Kpg+tzuJSYXqUFwLXa8fdS33zqmowqb3zg@mail.gmail.com

---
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
 tools/test-runner.c | 115 ++++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 123 insertions(+), 9 deletions(-)
---
base-commit: 7059c22db485a2586c274a810df6489b011264b6
change-id: 20261204-tr_vs-50f984d254cc

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

