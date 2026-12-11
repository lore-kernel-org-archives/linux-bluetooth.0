Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003466;
	b=nXAKe02YXq5eeMMVZQRPSoOAbeLQq49R2IWBIOQZsSLdjJiUIeBrZ8SavmJUU2nCPFiM
	 zY80DHIlqdd/ggkqRZpyiyrTGgNJL1O4uiRgSKitpBjOZEOPEspmnD95fyiHj6SIFjYWX
	 a6SZ/XYcvaNBvM9gdBRjd6PbUh6OEDiV10zNyhX/ABnbY2qk5xZXUpIufsoQ1JczNyrCB
	 DcRQuLk7jkvIMC6dtivBGrVqNwJXYCqNsFI3JFsAiRMd92ohFzbFzlaLxlnWMRde/MFIT
	 tqyCM2SouGxhTeNTdmhntnJwMsT1ZTIpPMX0nlQwD9R0YcMrBNCpgfUpH2cugVM831g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
	b=D2RIoTjG6pZsNFpTAipEJLbCBrv5+Faz+GNgzn+ODEASwE5OsRTb9Y3FFQKakruZAj/e
	 R4ZvaCE7by4OfPGqEfbB//XmO8hl2ycMji68Nn3rBXbbZCP6ET4sYLXt7OHZxGjmZSbrs
	 CG1/EvaIQ+A3fPxP6mA1V2hiQpC0uXZhSQeZFMUrf54r6GJKV3/AhxVUGQI8bB8h1pJQv
	 hGFW1AxCNrDtjqE0sGcGfWAR3iHdFln+sl/oEI85GDW0T5kMkG0KB8YHGOi2wqm6qjOuV
	 T+wZ5rrp+Cpkevf3CGVW9no1iTRlFQRLumtWASQEoOVk59hOTktKlN5mlf/wPg7ZnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbHdaM5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4exM4EF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D65606A6B2
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D65606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbHdaM5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4exM4EF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwHRP1724471
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:37:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=MbHdaM5g71ai+EAM
	of0EjHhXC9/xEjHDWlHviU4a7/IYpPT+Xy0fXog1u70crYvkmu3/WM5UVgzICYDe
	QPLKSbCeS3F1q4x5XsxdL1zOO1yAwGVAa2DJBxPcGjIt4/e+PKwtB5h6FMMsYmn0
	L7T13+owGAxjpq2Z4lZdvQuBFgcgKRNA80EgXuNssreZcaBvxSIdrmi54XH2yDzj
	n0kXeiGyrkuVx4F5gHXF0r5aFT7LgBnEXNQhG9JM/wHyzHQaoE1OkME81YuLN8Le
	fbFo4Kf13bMneMAdt13wSz3vNhA2nzsU2I/nkw827loTxwzwPVrVJk1Leqvnbeiv
	0aEcqA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb2a8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:37:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d9a3a6edso18027326d6.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003464; x=1797608264; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=C4exM4EFsvLuVQeOZeCiUWCXwZoKmIxsP+BqMtJfVsA4YxCifu5mLoSKMhc1bMcjwN
         arjBop7oPwPZPdP3Pad8o78mXZl/OaO4ZGGMpKZMRQKU+Cax/FG8EJ0ZT1RsnwoMIzqL
         B/Arfv+wsAuyfgKYfXKnxRYGrtwDQzqznSMXB883bdViiUhc5TLO6bhITmDl6HTJ+aAz
         E/G7WbrB7xF+RYS8zoSQqj/9I6KX6BfuiDeBn7yuXOjVXHCszHVAkNCHaRGhQbwRQwVG
         0kN/4xL65qVpeCbJ3vbKFFwO8x7/TUeQwzQFm78fav3LQSbIPEYqhxTfM86tqjKtYHZm
         O7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003464; x=1797608264;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=fi7aDfaVEw5TinxeYEumbL1xlbCxAWdH2jm1FTeEOEv1DPyUPhqkPAwZm/057uQz9L
         n9OX0Ly76nT7LEByo2T9qyMusR2UB6Q4rceszrOfThHXVtUS5dvOE6TGg1REN1XXhwdf
         3p/nTerW8hl1IUDJAZjK0opPwZFN7ITbB6yC0TvygMlEvzEz1EuW1hDLtb59Pg9tO28K
         5AMCvR3wPgoEMwjbysN1h2TALGBMIRfFVxGu5qBK/zNkvKjofWEn1nbkNHTmF9vrbNiG
         T7Hlx9GTrhaEqLLYy6+xmzAIJ92mcapaM1G96IT9xT9hOI7aY5LV9LGx3gGXGbjuZG7y
         epgQ==
X-Forwarded-Encrypted: i=1; AL+hErEnEsT7CR3PHIZ0TiO+b57MVqM5BvDAVXnpnSlO9LRFNxLJzsoHOOr86JCRvgIBnayGy7RZkXBWuq+YjkRcpfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EaISZH/CCxUIKQxl3X2W+RHlGCdxgedk5NWqMAhJvniSoXmUs
	XSF81hf1Z/B0mIY4kI55qkL8c0oKPZVcP+qNmFylyNsV42H1RZlgVthoRU0DMZNUv77RwLkgUbg
	GQ5c+q2teGE1XO8GZ8gLTdH3IIZtWpxrKoKQ3Ah8jE5r/LyyJEvCzniUNdBt2+5ub721/+RzZtq
	K7dLr/ZQ==
X-Gm-Gg: AZFdTZdeYMhokznvxO/hO+QC5mHpshQEbWxQgS+AComuw8/G5bdyzB/myBbB97IXz6e
	Il4aRx1QAh3Pmm97+yCoj4isDkRC1zlORzJ+8o+y9yAi48FAxqWkX8kvLvfobXHgfOUYhe/XirG
	5eQ9h2yNo461WAWkqJlR4QK414kTGVHYSGJDe8mK1nGGKlUtDXl/WRSBCV0ZSsdGqgQkKEoMTXU
	pTP8rgs11Ih8qQGZ5JxcJBZu+uhUqb7y8rolV9GGScG/3z8VadkJxNf+DV1JlPDBr9O0yfYvcS2
	jKxJb8wBQkE/l0kGcFWRUPdNN+tCRZXlryt1BRXGHGSD3WUbKH6MzeaxuWyAZVscppW8fBRHHf4
	n9QG+vp+5iaH/AG6YK3KfYL8BqLpscx16DKtnZbHy1zSY1lyr3QXpB0p66B8aFHKnUd6DjprE4l
	k4M+a+lf0dXP8A7g9XxWRLxwndve4XBIb728W3lnrJI8wPUpS9Z7pLv2i4gx4MactWRXMsSR28L
	zVTJy3HuGx5LS0PG3b3wNaRut1CC4lZvijxRBk=
X-Received: by 2002:ac8:5d07:0:b0:55d:3721:873c with SMTP id d75a77b69052e-55e990a6349mr57862401cf.34.1797003463629;
        Fri, 11 Dec 2026 07:37:43 -0800 (PST)
X-Received: by 2002:ac8:5d07:0:b0:55d:3721:873c with SMTP id d75a77b69052e-55e990a6349mr57861631cf.34.1797003463081;
        Fri, 11 Dec 2026 07:37:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm95410366b.3.2026.12.11.07.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:37:42 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:37 +0100
Subject: [PATCH v17 1/2] block: partitions: of: Attach partition fwnode to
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
Message-Id: <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
In-Reply-To: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX+wMTBhjSbNty
 tHredKYSO8lWE0Ld92dPsrW/bP8ZbrVThsBl4aGiZyYhefz5fTm8wXx0drjO78x3MAsxG6YfHj4
 VsA1GUFEf7Azp683IqhhHrXLOL2XchA=
X-Proofpoint-GUID: 8qeGSCtMdFOiiHAccbMunCyRtgpRVnvP
X-Proofpoint-ORIG-GUID: 8qeGSCtMdFOiiHAccbMunCyRtgpRVnvP
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c18c9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX0jQDlvMF2tWQ
 qvE4GS/HbC93oP1ZRCizImx0/qEXtn48d5jeC8h1+XMrd8Px2AtyL/bpoNSWccxhPlDOdEMQmsL
 MtxbbkrwYRAXhu2BKtgJ+iKoujnmn0GBu0KIcLppPMtk/6mCOyaC3e8Yf9Tac3lhyoekzzABkGH
 +ZHQwMyznHL6ZyqSvYPmZpahKdF8EpASmt1QX4cRFDiN54lv4f3v8zx1liK6I6N5RfhkNwm4Avo
 y9B7C+dDpvAb0t+xzkiGuT8KDTAfxGS6pw8CmR8P7vUrWzymyzpNSndWNFmp99yxIRBwQDK8TPR
 QrR9qgC573WK26VzFqq4GmzfBrc+tOiwOSopj7ak/dM9wFGGhFIRci1o1PEtEiI+Yy3JDoE1Phh
 aDG8nu8WJfMEtiiBPGnNZYxwh2S/CSA6y9U61bIM0PeWPpCImRexp4MdgR+IHh4M8oO2AaTKhTm
 EXcIsJcpTCeXDslb/Fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device, mirroring the whole-disk case. Only the
device tree node is attached, not the firmware node: no driver ever binds
to a partition, so it must not claim the node, which a device that does
bind one may need, such as an NVMEM layout described by that node.

This lets consumers describe per-partition properties in the device tree
(for example an NVMEM layout on a partition node) and look them up
through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL of_node.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 22 +++++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..d609c424331b7857ca222fb06e68fc1a71bf47cf 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,8 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/of.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +112,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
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
@@ -139,6 +150,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +259,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	of_node_put(dev->of_node);
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +307,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	/* attach the device tree node only, leave the firmware node unclaimed */
+	pdev->of_node = of_node_get(to_of_node(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +465,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +580,7 @@ static bool blk_add_partition(struct gendisk *disk,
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

