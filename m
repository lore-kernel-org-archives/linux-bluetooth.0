Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635492;
	b=LgOWX8bfpHzHd/z9ZNpa5sf0RNYrert4MUHBLQA5XlBIEQ9ZaDWhmCeSwwsoCj3ZamkW
	 OymSD1n7GGoTBD6sDpfaPb60qTlryqkLeEyQSE5dV++VEFJe3spZa+/svcJofjbAawGxC
	 gUjLb9DdwUVlVToqS+F80TJlagE1fes9KcQF89qNa7FVVyOvFTF0elyh9Xjh6OUYAKNgx
	 37Cb4+gvGqTyPjDv5I9Mfo314bJFWiIMf40wfXOWalMjVjWvlxL+rDhmgPMnLC/QYLa7c
	 6bzdX8ESiKS5sCgD6IbZ5v7m4ZQr2d3rgE7BTmKcpcJHvmxZt2eaWqMcSqgdAfwO03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0uxmqL2Tc2hrQAVZZujYJcJE8KH26CTXcHaoIUgiwNc=;
	b=2vP8uWcl0BErJ1hoyXWGZ1xWpFDRy1Ir5fBTnabsjQ6Mwn90ENWArsgafS1x+pDMUQF8
	 HQ9qo0A0fWoWSZ+jGkiWiB5oyAouEMZ3eeF06Eq7LpctAgFPUeXn/iboCSeTIf8c7lR0A
	 TeHCHQmmfEDiT0KBAtANZ7CpbcgkUxxmO3B9OIwtOwB1Y48cawNYSElOK8MxVKphbeqN6
	 B3ehJaF5QF6dM/4tfIzq1FXoXHeHGY92RdBnLGtydBdtXkQeWD9ID9IIw94v0VggZ41po
	 eR7vI8/0eFWAjJbkU8hwz7jMB2eHQUAdUnqm6nArkaxJtHUK/ed+7QSiEno/7YFwljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VV4Jaiip;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hfsfq5gQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509E8606A339
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 09:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509E8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VV4Jaiip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hfsfq5gQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76js7U2839523
	for <linux-bluetooth@vger.kernel.org>; Mon, 7 Dec 2026 09:24:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0uxmqL2Tc2hrQAVZZujYJcJE8KH26CTXcHaoIUgiwNc=; b=VV4JaiipofQhZU30
	cutRK60lJV9lxjTC6KeIUQKJQVRnndEtYnMkW3m+Xu6/mZSgAHzZTxuWEyDfhHTN
	d3uXVfOpLVC4FWSjm0avRIeZbExlA6hflZcKb9tnWoeyJNLlLdng1VwlgryLXNji
	8ShkvSDz9gYP45CuGoaCiJB6TmybTz5up+Ca0bNIncycLVvddd6GBYQ/y6y1BN80
	x0uvaQVBvr6+yPVEjiTxtARfKS8QTSWxfkepg9LX+y//8/oa8A0+H+n6eSWGEUqy
	Hb/lDpvFGvLifxvDmKAQTxwSrjjdin9Kl0hQPBiKUCr/2ayjBNR5DEkm54KZE772
	kk5tjQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56nma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:24:51 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99081ea787eso2287031241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 01:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635491; x=1797240291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uxmqL2Tc2hrQAVZZujYJcJE8KH26CTXcHaoIUgiwNc=;
        b=Hfsfq5gQh7UI5c3OI5e1SEblDGU1Vf9psXgT/Gh9n5bR8+wVmpmZI4nsHGuF2xjaHr
         sQaL9jEg0Z2VP7n2ZKzj+v0vwOo3hd2La321RxVI01JFVhcvqNFWLwxF1b798WzT+qLk
         faXayfulP8Vv+wmX0VG8tLkeL8rrbCH3m9ti80fOKbHk23yFjhCHXChnZ43Gj2Qlcdq2
         NdHRwcB62+D1LUjChIuJycbtd+XBzOoJlrIXyT/vBPiZTgx0bd3czQXiOGe15qz9i0Y/
         zTq/P4RdPK1jMlP2GwmJEm4Mf49z123iCdxyyljmGSJzb5LpTvOxRHh4lymQKj72YOax
         hTMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635491; x=1797240291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uxmqL2Tc2hrQAVZZujYJcJE8KH26CTXcHaoIUgiwNc=;
        b=XzyVSzTIhYZZiiWVUE/jFh2vtvPRT35nI3tst5HnnJ6buugo2w251PZryGcAiu0o8v
         VKbiLTovvCUK88arI5hWPYY2L+QtaYGahm4ImNdM5LjEYUGdH6QsmnvoPnieaHEX+0kd
         4UJqkVtulfVs6A39ggKTrO6LdR/HNHfHJBNnXgZLyYRpKgA/7qITxtleEqRan96j0vri
         70FRrSOkJ4oz19iEQ7PEt40MR/OBrVEl55HNw3lAnlMxNI+EtEgi/jwA2TQd9Hh5vbiQ
         tTcDrIPhRY2rhiSySvLbtXIdgTR1XQCiITSkQG6g+Qi0x0IRFbQE0ucN7kBhtHYyx7ZR
         1R/Q==
X-Forwarded-Encrypted: i=1; AL+hErHyXO9Yh0iV3gBHFsDm+aqI08vI4tzgNn09JF+Ue4WsoWheTXiit3qyVFo0OAPZG95i+8KPDc4EicnoSjpXgos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPXsq2kH2qahe+0t932ApwVqD6qSiIKptVxkB50C3SVAkf3nq7
	RZbvmClFY3wil8bBQcDL1daEbU5CxbO1QwukaTfi/I0mkFjtCIys6BQbmEL8dbwgo4bdALpHAvY
	KBqFOGB8BPLIXe33Blbi0MUrgPfbTEn8aBpIPi5BTBrV29a5x7ph0LLFrFFwYH/9DRRm+0rw=
X-Gm-Gg: AZFdTZcqDJJhwwrXVj32PyzyiypV4LZwEUshDubjEoV+lrZIVZj8XD85oUdOSkchTig
	QrZiknz5uEWfmGkcugQW8fyrnAyBE4iTV/ZEecIpc+mTftj0xCLeCwOUzLMwoc8C8k2JIHCPrT7
	skg0VRb9vrKoTW8evW1QEZ/Ouaniaz3DVVkwb6wVyewn4AV4ibPdudDaUovjxc18ydXAnDwOaHD
	Xpm3EOzvYMeMvhcceecYebH2JLPF31FZ4NAUDKkfZQf+VNdPuPZlsXmXWsDsnx1bZIpgVugtoW4
	TJVbNg2tcABwiilegt6M747StmnBk0o/AtK1j11jnX7tsPuudR0SbjzbXmR54yd5UETjZEaWmmn
	ZnKN9Kdbwro46ZOE+ROJi/Z+5q1WX2qTWUsO56LOzoMwKQ88XSRTFWYx8hjAz37GHyPA3MtXKtL
	jzvQ6ZrU8BHf3qGuEGk//EK6ybOPDfiHRh3/n/MHeRYsf6PzcL3qieQderVXhi9xn4T6hBq7HZm
	89GQ3ugnxSZ6k3ezMzlBNh4iMfm
X-Received: by 2002:a05:6102:950:b0:7b4:879c:bb76 with SMTP id ada2fe7eead31-7daec822b18mr10230641137.21.1796635490477;
        Mon, 07 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:a05:6102:950:b0:7b4:879c:bb76 with SMTP id ada2fe7eead31-7daec822b18mr10230621137.21.1796635489983;
        Mon, 07 Dec 2026 01:24:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:41 +0100
Subject: [PATCH v15 2/2] block: implement NVMEM provider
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
Message-Id: <20261207-block-as-nvmem-v15-2-3beab20f0f95@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyUnOxJGHA3gO
 kuafxZTQnyO20wiIZvXrdXA0/29A9k01xTAFQGFAPekKDT6wW1V3EcCsYSkpuSzY/7hjrBSMYFv
 Pb12Tx1vXvqhZRBa9aRKu16rcQiwAoQ=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167b63 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VT4XjZGOAAAA:8 a=NUa0fcvT128xO576o9MA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-GUID: xsbT5msl90jMawqf4lJA3hojee_1HO6P
X-Proofpoint-ORIG-GUID: xsbT5msl90jMawqf4lJA3hojee_1HO6P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzZzOvtOCQQSt
 NWwamNE63+Y/eqT+EC1zLUyUXBZh6vJKGbhDRbmgQ/a2J4gSQCe1vrbWUdOuu5gRKJRww4SsJHq
 wr1k4CaAGdPlueqdqQ+90knyEhYOW7vhIV+enWkfLfZtN+DmEUZhMwpJqMBeuY4XWrctxBn7tVK
 xDYdIOfaOldYRWZLQPt8l4+SeWMLY7sZrdfdDqiLR2WejxYnfiMArkLKbHTwW75ijf0YpB0k1E+
 +3+z8eASEoLm19bF3oSciz0aTuMhHFTRnkF9pv30bSDcrDgGGCWvorqwJrPGGAaPqR0EJ09cBYs
 BrR/ly9/a6vCrYJdWZyALUL31dhUYY/eIgdwOhXcSWLxzkKqNu6KCqJ2TyEYyY+R5ZGzJ++XZx+
 LEWY+dNirTWvKkoEqAWzodkuWGJKJHGcfDcUWNjLbGog0samTa7v4c94rszH7qB6wdpCtyUbFU4
 Libul8oXJVW6qLizN0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

On embedded devices using an eMMC it is common that one or more partitions
on the eMMC are used to store MAC addresses and Wi-Fi calibration EEPROM
data. Allow referencing the partition in device tree for the kernel and
Wi-Fi drivers accessing it via the NVMEM layer.

NVMEM is registered for a block device whose OF node describes an NVMEM
layout, either via an "nvmem-layout" child or by being a "fixed-layout"
node itself (e.g. an eMMC boot partition associated through its mmc-card
node). It is a read-only side channel onto a block device that stays fully
usable, and never takes ownership of it.

Reads are served from the page cache of the block device, the same way the
partition table itself is read (see read_part_sector()), so they are
coherent with the other users of that block device.

Exclusive openers are turned away with -EBUSY, a block device described as
an NVMEM provider in the device tree is not a filesystem, md or dm member.
Openers that do not ask for exclusive access (udev, blkid, dd) keep working
and see the same data through the shared page cache.

Consumers looking up a cell before the provider shows up get -EPROBE_DEFER
from the NVMEM core and retry later. That is also all they can rely on
here, the block device owns the firmware node describing the layout but
never binds a driver to it, so the node is flagged as initialized without
one to keep fw_devlink from waiting for that driver.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 MAINTAINERS               |   1 +
 block/Kconfig             |  11 ++++
 block/Makefile            |   1 +
 block/bdev.c              |  16 ++++++
 block/blk-nvmem.c         | 138 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  21 +++++++
 block/genhd.c             |   5 ++
 block/partitions/core.c   |   5 ++
 include/linux/blk_types.h |   4 ++
 9 files changed, 202 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf4665bf89376877f1ca883cb1b2a..0527aff11c92291aca50a4e716eca0438a583b28 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20323,6 +20323,7 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git
 F:	Documentation/ABI/stable/sysfs-bus-nvmem
 F:	Documentation/devicetree/bindings/nvmem/
+F:	block/blk-nvmem.c
 F:	drivers/nvmem/
 F:	include/dt-bindings/nvmem/
 F:	include/linux/nvmem-consumer.h
diff --git a/block/Kconfig b/block/Kconfig
index 70e4a66d941ff66ecb0ec34f4f7eff7fd1e4be40..4899ad572c71ffdbb62460d57623216254893ddc 100644
--- a/block/Kconfig
+++ b/block/Kconfig
@@ -209,6 +209,17 @@ config BLK_INLINE_ENCRYPTION_FALLBACK
 	  by falling back to the kernel crypto API when inline
 	  encryption hardware is not present.
 
+config BLK_NVMEM
+	bool "Block device NVMEM provider"
+	depends on OF
+	depends on NVMEM
+	help
+	  Allow block devices (or partitions) to act as NVMEM providers,
+	  exposing factory-provisioned data such as MAC addresses or Wi-Fi
+	  calibration blobs to the drivers that consume them. This is
+	  typically used on embedded devices where such data is stored in a
+	  dedicated area of an eMMC, instead of a separate EEPROM or OTP.
+
 source "block/partitions/Kconfig"
 
 config BLK_PM
diff --git a/block/Makefile b/block/Makefile
index e7bd320e3d6971a8abf584f5de42776bb54e8216..826af86edce4e86eceb06c744e740abd0cab139f 100644
--- a/block/Makefile
+++ b/block/Makefile
@@ -39,3 +39,4 @@ obj-$(CONFIG_BLK_INLINE_ENCRYPTION)	+= blk-crypto.o blk-crypto-profile.o \
 					   blk-crypto-sysfs.o
 obj-$(CONFIG_BLK_INLINE_ENCRYPTION_FALLBACK)	+= blk-crypto-fallback.o
 obj-$(CONFIG_BLOCK_HOLDER_DEPRECATED)	+= holder.o
+obj-$(CONFIG_BLK_NVMEM)		+= blk-nvmem.o
diff --git a/block/bdev.c b/block/bdev.c
index e0a3dbb06837f0e82016cd531264e7d55cfddc23..4abb6ed5463ba4d80bfebd91813fbd291e05fe56 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -151,6 +151,20 @@ static void set_init_blocksize(struct block_device *bdev)
 				    get_order(bsize));
 }
 
+/**
+ * bdev_init_blocksize - Initialize the block size of a block device
+ * @bdev:	block device to set up
+ *
+ * Does nothing if @bdev is already open.
+ */
+void bdev_init_blocksize(struct block_device *bdev)
+{
+	lockdep_assert_held(&bdev->bd_disk->open_mutex);
+
+	if (!atomic_read(&bdev->bd_openers))
+		set_init_blocksize(bdev);
+}
+
 /**
  * bdev_validate_blocksize - check that this block size is acceptable
  * @bdev:	blockdevice to check
@@ -994,6 +1008,8 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	if (!try_module_get(disk->fops->owner))
 		goto abort_claiming;
 	ret = -EBUSY;
+	if (holder && bdev_is_nvmem(bdev))
+		goto put_module;
 	if (!bdev_may_open(bdev, mode))
 		goto put_module;
 	if (bdev_is_partition(bdev))
diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
new file mode 100644
index 0000000000000000000000000000000000000000..2482726e9971011fb30e3608f1d2ebfaed7158db
--- /dev/null
+++ b/block/blk-nvmem.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * block device NVMEM provider
+ *
+ * Copyright (c) 2024 Daniel Golle <daniel@makrotopia.org>
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Useful on devices using a whole disk or a partition (e.g. an eMMC boot
+ * partition) to store MAC addresses, Bluetooth addresses or Wi-Fi
+ * calibration EEPROM data.
+ *
+ * The NVMEM device is a read-only side channel onto a block device that stays
+ * fully usable, and never takes ownership of it. Reads go through the page
+ * cache of the block device, so they are coherent with the other users of that
+ * same block device, but the data is only as stable as whatever owns the block
+ * device keeps it.
+ */
+
+#include <linux/device.h>
+#include <linux/highmem.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/pagemap.h>
+#include <linux/property.h>
+
+#include "blk.h"
+
+static int blk_nvmem_reg_read(void *priv, unsigned int from,
+			      void *val, size_t bytes)
+{
+	struct block_device *bdev = priv;
+	struct address_space *mapping = bdev->bd_mapping;
+	loff_t pos = from;
+
+	/* the device may have shrunk since the NVMEM device was registered */
+	if (pos + bytes > bdev_nr_bytes(bdev))
+		return -EIO;
+
+	while (bytes) {
+		struct folio *folio;
+		size_t offset, len;
+
+		folio = read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);
+		if (IS_ERR(folio))
+			return PTR_ERR(folio);
+
+		offset = offset_in_folio(folio, pos);
+		len = min(bytes, folio_size(folio) - offset);
+		memcpy_from_folio(val, folio, offset, len);
+		folio_put(folio);
+
+		val += len;
+		pos += len;
+		bytes -= len;
+	}
+
+	return 0;
+}
+
+void blk_nvmem_add(struct block_device *bdev)
+{
+	struct device *dev = &bdev->bd_device;
+	struct device_node *np = dev_of_node(dev);
+	loff_t size = bdev_nr_bytes(bdev);
+	struct nvmem_config config = {
+		.id		= NVMEM_DEVID_NONE,
+		.owner		= THIS_MODULE,
+		.word_size	= 1,
+		.stride		= 1,
+		.read_only	= true,
+		.root_only	= true,
+		.ignore_wp	= true,
+		.dev		= dev,
+		.name		= dev_name(dev),
+		.of_node	= np,
+		.priv		= bdev,
+		.reg_read	= blk_nvmem_reg_read,
+	};
+	struct nvmem_device *nvmem;
+	struct device_node *child;
+
+	lockdep_assert_held(&bdev->bd_disk->open_mutex);
+
+	/* skip devices which do not have a device tree node */
+	if (!np)
+		return;
+
+	/*
+	 * Only register devices which the device tree describes a layout for,
+	 * either in an "nvmem-layout" child node or on the node itself, as
+	 * of_nvmem_layout_get_container() looks it up.
+	 */
+	child = of_get_child_by_name(np, "nvmem-layout");
+	if (child)
+		of_node_put(child);
+	else if (!of_device_is_compatible(np, "fixed-layout"))
+		return;
+
+	/* nvmem_config.size is an int, so reject anything that would overflow */
+	if (size > INT_MAX) {
+		dev_warn(dev, "block device too large to be an NVMEM\n");
+		return;
+	}
+
+	config.size = size;
+
+	bdev_init_blocksize(bdev);
+
+	/*
+	 * The block device owns the firmware node but never binds a driver to it,
+	 * so the consumers of the cells would wait for a driver that never shows up.
+	 * Flag the node as initialized without one, like the other non-drv providers.
+	 */
+	fwnode_dev_initialized(dev_fwnode(dev), true);
+
+	nvmem = nvmem_register(&config);
+	if (IS_ERR(nvmem)) {
+		dev_err(dev, "Failed to register NVMEM device (%pe)\n", nvmem);
+		fwnode_dev_initialized(dev_fwnode(dev), false);
+		return;
+	}
+
+	bdev->bd_nvmem = nvmem;
+}
+
+/*
+ * Relies on GD_DEAD being set before, so that nvmem readers error out
+ * instead of waiting for the unfreeze.
+ */
+void blk_nvmem_del(struct block_device *bdev)
+{
+	if (!bdev->bd_nvmem)
+		return;
+
+	nvmem_unregister(bdev->bd_nvmem);
+	bdev->bd_nvmem = NULL;
+	fwnode_dev_initialized(dev_fwnode(&bdev->bd_device), false);
+}
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfbd453ae4cfa993e8971ceb36d916e..61fca20c053d4efcfe2ef67aaac236c7b8dd3a13 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -647,6 +647,7 @@ struct block_device *bdev_alloc(struct gendisk *disk, u8 partno);
 void bdev_add(struct block_device *bdev, dev_t dev);
 void bdev_unhash(struct block_device *bdev);
 void bdev_drop(struct block_device *bdev);
+void bdev_init_blocksize(struct block_device *bdev);
 
 int blk_alloc_ext_minor(void);
 void blk_free_ext_minor(unsigned int minor);
@@ -839,4 +840,24 @@ static inline void blk_debugfs_unlock(struct request_queue *q,
 	memalloc_noio_restore(memflags);
 }
 
+#ifdef CONFIG_BLK_NVMEM
+void blk_nvmem_add(struct block_device *bdev);
+void blk_nvmem_del(struct block_device *bdev);
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	lockdep_assert_held(&bdev->bd_disk->open_mutex);
+
+	return bdev->bd_nvmem;
+}
+#else
+static inline void blk_nvmem_add(struct block_device *bdev) {}
+static inline void blk_nvmem_del(struct block_device *bdev) {}
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+#endif
+
 #endif /* BLK_INTERNAL_H */
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae11eb8bccf5db8d5d5eaa0fa186a8..510fa2272d2ec06ea12e414f2f14bc4bb6e933ee 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -417,6 +417,10 @@ static void add_disk_final(struct gendisk *disk)
 		 */
 		dev_set_uevent_suppress(ddev, 0);
 		disk_uevent(disk, KOBJ_ADD);
+
+		mutex_lock(&disk->open_mutex);
+		blk_nvmem_add(disk->part0);
+		mutex_unlock(&disk->open_mutex);
 	}
 
 	blk_apply_bdi_limits(disk->bdi, &disk->queue->limits);
@@ -732,6 +736,7 @@ static void __del_gendisk(struct gendisk *disk)
 		blk_freeze_acquire_lock(q);
 	xa_for_each_start(&disk->part_tbl, idx, part, 1)
 		drop_partition(part);
+	blk_nvmem_del(disk->part0);
 	mutex_unlock(&disk->open_mutex);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
diff --git a/block/partitions/core.c b/block/partitions/core.c
index eee954df1ac6ef7dd4f02ad5c9d49aed778bf015..c83227710584a6feb25c8abae3b319cfae9cce5b 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -289,6 +289,8 @@ void drop_partition(struct block_device *part)
 	xa_erase(&part->bd_disk->part_tbl, bdev_partno(part));
 	kobject_put(part->bd_holder_dir);
 
+	blk_nvmem_del(part);
+
 	device_del(&part->bd_device);
 	put_device(&part->bd_device);
 }
@@ -406,6 +408,9 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	/* suppress uevent if the disk suppresses it */
 	if (!dev_get_uevent_suppress(ddev))
 		kobject_uevent(&pdev->kobj, KOBJ_ADD);
+
+	blk_nvmem_add(bdev);
+
 	return bdev;
 
 out_del:
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 644b9528f2749f82df4d014adc0149dc42c986a8..980cc4e0f9e7581be31ed93522ac6e29a61be71f 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -15,6 +15,7 @@
 struct bio_set;
 struct bio;
 struct bio_integrity_payload;
+struct nvmem_device;
 struct page;
 struct io_context;
 struct cgroup_subsys_state;
@@ -74,6 +75,9 @@ struct block_device {
 	int			bd_writers;
 #ifdef CONFIG_SECURITY
 	void			*bd_security;
+#endif
+#ifdef CONFIG_BLK_NVMEM
+	struct nvmem_device	*bd_nvmem; /* Protected by disk->open_mutex */
 #endif
 	/*
 	 * keep this out-of-line as it's both big and not needed in the fast

-- 
2.34.1

