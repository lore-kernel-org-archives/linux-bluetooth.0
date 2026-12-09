Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822984;
	b=Mcz4GHvaAY27MNGXsS2QsO6tZcqoKpHOgDErsUWfJr3iEpKXqxh4e7NIX0HunUbf69xJ
	 J7K70FFU4L+YYE8DrLw+ExxIMQb8KVCo+2v94/Z6IQFDhFKg24YuwJmGtAEYCKMT54Fy5
	 Tn6jiilGaLeE8fU9ofD8f4UNtf0x27RWvJfV9FR0oIHEwgd5fUnYc2GiaYZFYEqbUbtaE
	 UzrWqG20pRGmbTM9svU/+RYGpSJoJgEq3zm2sVUOi6Y9ce4NOGeKGQlbRl0NlRij78EKQ
	 jojWKePTq/oDwUjOa1SUXcb409k1ID06iPzP6+qlrdKVrmAa9ckZEOYnrhrzCrZXUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
	b=kOujY4I1QiuzpbeeeN6yWJIB/NhSJNKht4bgGewbXAXPrAmPWFU48E3ytWFjEVh75rNs
	 EyVPYHwynoJ0Xs8yZUnSdgCBvf47DDyng69f/beE5y5m0Qxd+genqRVfbKTgaEiQ9rOq+
	 p6KoeMvE3y2SPWVE7Esmqc3ngneTnlDYlE4gqwzEjTM5QHndrAWBsjNG3XWJOL4tb61+w
	 jw17bLAP8jnq0e5acDKdTaXMoN5xgXTMAx8vGNNUZRLuWWQQrId7wskVfpVJpPm4IZ2YN
	 UjfgGQx00h01GbQGzrnNlOQ3/laZX+Fxyo5AS+27jAsP7yLzJb3T3EjO7Yc0MXWiiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oq845YAV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B77B606A6A3
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B77B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oq845YAV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASCI02324241
	for <linux-bluetooth@vger.kernel.org>; Wed, 9 Dec 2026 13:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=Hv3E44jCS2juD9nu
	SXxZom/pYvSfeZvoGOLq46ZalP4V8m0AVGt5lhZuYAh3hCpw/c90pQVMBAdSgAFi
	dHizomd1/PmzCyhjIw8KMw7F/vQfSW/jx1SD6bIA5kqfGhJG79Hl7nxeccheXIVp
	3RlgIQe/n771u1ZFAgBRmG7y9oaGCeicwEMOcRipRcPk2Zdw6tpnHwdwv9Rsu7XE
	pAxeWEo48kbwG9zBQS+uzWcVowWqggbfAhGYJUXKikRPI8RlYUq+YsjqzkwRht2+
	xHZ8GVkGKzCKqWbjqYyIt+3g/HUGjtD/Mj8g6XymS59xiaVO+Mzwx2HiHgaTArNo
	LygDDQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhfg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 13:29:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so176642785a.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822983; x=1797427783; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=Oq845YAVhb6r1mQF/q0dyAtjNi92X4hdzJqnPuWCc5xyQVmiP5U2S9mfywdNKwmI4e
         Qi89DpFzCY1OMfPVEn22XP5vJt/mgfEjrBVGkmXM64LSi7RZr56kNlw1NrzHqaDWrlCb
         iPc/A4lIuFZEmjSfX2KyA+wyKEuWx8sfnMb6D71TeM2VYj9mTpLF4sRWnwRJ4xZPLZFC
         n8+Pz/fiO4+4vDx0Rkv12rM8XQwK6JAcWGim5b6qhasmsSrsi/wS8kCjsvawfm7bzFEM
         lZmtNUKcEJoTO0N+5moJc1cFAhzHrrtYaBXcoldgbCS4A+OSe6+i2jcDS//0Q9o+wTQJ
         bXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822983; x=1797427783;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=Dr7f7+VtwFsjOqvgVbIPzLHqFfor80CfjF7BZE/VLyGj5EbdNeO17bddTYYENUVIVr
         xR0Jc1Lj5gWoFg1Sjcl9TNeDw8dpGyW7/eZCyW3CNGkHAagfiot5SmdBJLDRhyXxNkyf
         lM1Ywq8tXkRMtcIJzQhr2MJuVnRGzCjVwU9n7BVnvh1jhtss19SYH7fa7QHlL9Jw0wn0
         LMVCl2OSpdcPgSORWvlYt+OxSbIFMPaJShAQv15KOwPH0Oynf6/PeqFvNvAk0E+ptSHo
         pZnTLZ8KZKcbsqge3YQ68cwJF5gGjYUvs6S5QQhscenwsK3Ypg2BjzBj5IhihKyEbr5c
         ZjLA==
X-Forwarded-Encrypted: i=1; AL+hErF24DCZugQujj3PH+TUpL8K3BSHmXEletOU9zVsIR2DYBayZK6mLDzJyJnX6bt85fWllnSDx+EQUj/Ai6zuJ9E=@vger.kernel.org
X-Gm-Message-State: APuU4Z++uRDMtTZs81ZoPMCYy7EeZ8yJOWA02/LAXuge8RP5paajv8mb
	a6zIBP9yuRnbrMxcGmZ5ki9AjIrQuYdusOKmimOgvtdTJNwuWM5whzJenzX3zhesDrjKSFDkidQ
	kT0NJrin6WEUCZ9uPvz/J+XHg2WTWB+tHLimm4pOuV5s8Bz136Rqo4SLPhfzpEHFpBio2hd8=
X-Gm-Gg: AZFdTZc83oLWbpwarletjpuCbcepQkGAR2UZBWczajj00DkWZtqGNUBJbC8FRumKViZ
	vtgnirRpzANuv5WZ9o2eLb0qdFnXWBztmAm5jocKlGq+ADY/jJfkrhlfSCx2gOJg++Gpm6Tfgoi
	pcNSNce47lM879IBxHgHp/2DG9RcSPQ68riZ5YKxaPrH1JBuF+eKUTWJDuKdvWOU7MycnyrcsAb
	Xzmo3yVnTA9+TvXkKgZGCvmgqhguKGxjvLNCuyqU/TB5zbBlozuLDaHxu0qioahGtfKSwxif857
	1VASr3FUtMcSjdpnTKSKpfGRUcE8eSqlXB3p+NemYUIHOhWjuvbO3iXPMKVYZ606PIn8MTpU1Di
	zUmSD+YauLfAmJfEh/43x1pDlfpKDePPVTkOkLfm8L5E/5ODSNMqWtF8It1siVHIGu+RuI7WFx9
	mmBRFk1vrXEm6Qs+mrna1Dks92izpYqOU8aBZ5u/cV2vAJxLBgcBKv5+0ob762d72lPJBL/mrwr
	VEFK27Csg3WT3j0opA4Op31yAnM
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34853901cf.12.1796822982273;
        Wed, 09 Dec 2026 05:29:42 -0800 (PST)
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34852871cf.12.1796822981586;
        Wed, 09 Dec 2026 05:29:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:35 +0100
Subject: [PATCH v16 1/2] block: partitions: of: Attach partition fwnode to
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
Message-Id: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: k6Qo_SfQQgc6QrKBjXyQumOAxeNb6L-H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX0pMYsQiuksdz
 Ua4688DcLc/JXMmZiJaZ1Bicdbp1+7JWwGU31f3E+5mityn8ub4CRrB9O2kzxu2Y3YN+Vu4obPu
 lJATlmaAw12qBwVXRsbNdv2t4+p9dWz6O/a2CfQCx/jogoFLhLRvZEIDDfkYKo2NCwhpW4bauuh
 Zy8BhP46NClymGZUezqmt9zRKor6qN2ZvMiziXrMCbz5StBItdEODfYIdAtp5WyrAzLxDXjMgZA
 MnUgc6MYPMNBFoCd9n4guY9KJ67t4JgXM0Q+i6Pbt2Mp5xiWGH6fbqgz9Hede/mFPj0r/kPu3+T
 Gr/ljVRqKSemdIt/g7LQWPM56MShIRuVp8Hci7TfQAg4aifF8SzpPZjSv8Zj3y6tqhLVOg/21EX
 aCGdM+FJ2nsX8vba5h5ReQf2DoOYtgnMZgFzoxD0FKjTU1NkeR86jLBw3Fasa1z75e3VDbR/KaS
 BnbwrGaIU1bWtwSDIAg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1957c7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: k6Qo_SfQQgc6QrKBjXyQumOAxeNb6L-H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXxdyN19MaNgvn
 o+IaHbiJd3DqaK6kaGrBzW1jANfPi11bykQeM6S85B3Yt+/8jpvAu1Sk76eMqD5kGF68v6QQPTH
 44oid9lVRoOmrDwTARwAiKM4l3bNKRQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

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

