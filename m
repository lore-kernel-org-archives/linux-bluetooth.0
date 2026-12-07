Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635491;
	b=rF4beWsjVzGP+lv4e5qW0Euxgi8ceQr4DH6yTq+8p5QQ/rM7AS9q0roJlbKKKzelgFVR
	 15JCpsBaCK4gVW9oJIOpBkgYsXn9cUQYXQOHNMlQ2fYRdgiCbhVyTjI8iJtfae7hr4t/S
	 TmpbgNLe3lEkiXjK207Pln9pD4JCN/2ecGdgbJrSJuuqfEiV9lEGtdyRcrRMBnq+IPhOd
	 +ZdN4bNaOjNBEuc1w5b0/xfpZ68lDS39gR8pM101M0QcSdKswhSzdi9xmf5qnaqsS6u1Y
	 3OoRTzbiWcxPpOci0IbpsveQRzGsg/BZ5PmtorgQOVXSaCohIFsNBeiPyE+w+QtXERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=NHHEkYI9jCWwcmiwpRua/aRJk0dq5D3XfppqPBrGMPCnJFK1Q6mPx9hLTbTr0QuKHqeA
	 n5+29lwYrCIoDa0jvFO6jtzzb/WykzmGtkrnGb2/t/XRFjT82D4uAzvio5tQHcVtO+ICx
	 wRHb+CldrlGcwCDBbSKfJXsL5gmtz9HfRSgSi+WbHANWEmHCmacsDAOtERzsPNNrf04/C
	 8KIsJQcVZQQd/2heMIyxka0DvzaPjKfiuWs8DH0QOn6SyBiLO0bvHeTwOxSja2la62p22
	 Cge9uJDWAyTpH1ZG3egKJZAHIViwqiBYeoE4bE2N2I1agd+5optbBKAR3JUaw+IdCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0bSY88";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C2E606A6A3
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 09:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C2E606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0bSY88
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsRk1900633
	for <linux-bluetooth@vger.kernel.org>; Mon, 7 Dec 2026 09:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ORPzmsW+budKeNmN
	OsnawHo27GXZqN6s69C0+mbmxgxjoaLNh7+8OtN/kHgamoLOYVrbPA+DCitHvkyJ
	bBC0vODP31tI7+iuzRJMxmvy1BGuXWrpPlLG0AUwAVcHN+fm3Y+SwLzGwkxr1bSW
	nuoryOiGO32p/4CjSp43eIX2X7ommX+MrMZHmhhwQwgI+Y+5FYCnrFIc21fhDFKf
	KeibVftDd3e1tSea+XC834ooQzzt0SKKH5Y46wJ3hAReGrPTGTkrbzGlDi13U12E
	TMlcliSzP6Qkz8FRzyZors7xhBI8UiPHbVtXy5Wu3RID90f2XP+t0zlJequM5VRC
	EXV2dA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s1av-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:24:49 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db29d66e9eso8305137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 01:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635488; x=1797240288; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=V/0bSY88TNZ1/RF6fLGB6s99bHidCE4kyHbWtpW5Ubxj/5XyUlpU85FgJ6vqIdYn0z
         vP7QGGPKWv5FOw8ri4cJ7gTu1gup4btKBjXNWfIPBI3RhRmIs9v0wmHSn91BHPqffT7X
         Zlzwud++8OORQxgRvQ2On68D/SHTjPNNjChIZVqhL/28mESx9cRuJ5hlimZMcS4a8S7v
         1s3q8AhBLfMRMRsLCaeetiS9GBqhkZudhfjG/ptZWG39Cyhk2g7YR+hi5/SfwRfdFXHZ
         p8PLyVzS87B4wpf1q3DsWScRCBTMcTPPtLLgtvWqQHooNHeeAVWkdxQE6pDE2wFBz81E
         nKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635488; x=1797240288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=fpwlQv0s9YxbTC8WsBi10BueCMGlWACcTY2XzHclixu1WCZVzUerkiwxIOjVA/bqxl
         mQUBSulnSdI0YTSHjdWWiLlXulXJbG/34M2GFqtRCSMsGqfkabVPqTl8L1B7GqE9TuHD
         zJzfZ9DVpQemb8mHjjS7exfbKNyq4xMg3gDAWVVIm4AzJ8x8DjiRyunnTFm/N+YHoo43
         aAlsWnAD5ydY435Cov7n4pAPzv1jF5DytUUpEGA7RQ7udChJYVSWE5r+9KW3alcgnv0x
         IXkdLQI9J7xGQBTHOjgZJCeLspH7ZPPVPHMQ2T1QauPupXExLZk4AsDOibuQFYbLgkuP
         9fCg==
X-Forwarded-Encrypted: i=1; AL+hErFmXFxWHkuTTgwO5d//PKCdhpTBjnMO5HPmXmeNY/KkypR4GhIanODOF+gdwMubVwU9fcIG8C6DriFyOVFl0Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV/LZr3gFbG/5upkCOgf8dMx5cROwH0T/dGK2NxgZZeHjGLJ82
	RYaqfInYwNi5tX3wkDUK3ypKbSdiXxXiIXYyPEdq3BOTNNRsw3KZeHVS6H+crpaGg63lSJ2vZz0
	4JqLDAjh3SVdRz7vvLXW0cUPhV/RlY0ugSasQgtAcGzlgEe3XPJ9DZ0ya5+zmeQU7n7cqNtU=
X-Gm-Gg: AZFdTZfo6J/U6/LwHN8Yi5h2OhBLcdCZqIXKvT7zyBnjpPl8jpabiMG1DJKFnsBgYsn
	tzpYxDN0tO1cSuXY5sBjZVzRPE20ugn9ZP5tmUCUDKUOh7k1cxNVlnmqC7r8x/ud9aEudxYtHfs
	QMWo0F89nN58192AJ7YlQJftuwY4eP/Fno3e/+Ebt2JcZqRpxrjDgs5lgo/3WBdaV9S77ufcZWS
	BskBGLT3hHp5948zMm6MY64q9sH9Tammls9I8CJG1VSB8s9KbINwmA+ci53677oCEV7GPrA+JbB
	PWvP/DS5Px3qUCXgH01Uv5EYBumUrU7whyG74hc0hZujsUkDLFB+Pwq5nvPiVieM64zvZL80n0x
	aJAv+3+ZVbedJbZy5XtZIZKe9M2r+LH/pM+MhM3cyKjW9AanHikhwpRqBaj0oyll7TaXH4s/+Y0
	p+2RA/XAHPZd/KnV3TMa5A36XGmd+vVPj3y0fe7tYAr7KEcKMdUOQp6PB4u4KGcmiWTZNomLt48
	0MSERmiiKBL6u2Df8LhNnOO5ifv
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995622137.5.1796635488034;
        Mon, 07 Dec 2026 01:24:48 -0800 (PST)
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995610137.5.1796635487552;
        Mon, 07 Dec 2026 01:24:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:40 +0100
Subject: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
In-Reply-To: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyVRlSVmYbqwe
 XI6FXLfiAHaRcZTOa2QLXlrip3n1muha40Q3ywmszeipkDNNzLYqHBox4WvoxP4GOGygFyQiDWB
 ljZvQkoisMjylO9AM4floRQf/L5btCuXCZO5g0WY9YoDJXsyoGjX8e05XeR6cLSQC+fz7ISP3m0
 9+zHXUnemG0lwtoqbQXVEg/NgkJSuEx9fcBcP70smqJLXbJa7tBleWjPmGUg1nZKPF7zFzukyNO
 2Z9efgzJDvfg4PG5u3TNgnVi7LbP3utLOWikddu2M0Msx0m6Cy+5xcuEGgXmz7bby3DD04D1Q5w
 D5i8GremB0LMqobcSbzksh8jMI/H+sop9IEbh3iqsN5v0fRPe7OrK9u74DPcEMJamStO7+sS9nQ
 vMpOOayVtpt5p4HqpkV93ptx9hUSPiJFzRwLyvp58JzmyUbxiSsY/RMa9sjVlhED5ykQrQjLViC
 ugB7OQZijxYRLj9r8zw==
X-Proofpoint-ORIG-GUID: kAlVLxyycAz4z1qSbUbMoM1L_xSNg2o5
X-Proofpoint-GUID: kAlVLxyycAz4z1qSbUbMoM1L_xSNg2o5
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167b61 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6CH72E3sX3af
 qZuHowwnZtpvJ0JvSDglm7DqO0VaElDY6TBYUlX44eOn8miyE2kmIcDNkfGhEDY4GMhgmOhtQ73
 jTPANGNmjn5ZFYAvtwHaxzRVC8JT82s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

