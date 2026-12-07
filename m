Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635488;
	b=29x3r17dS2EsaORj1KYKUU7eN/vL3P6pii5qlnHanuZ8W1sY2HhNngDlp7nEZ23otE8T
	 oBWqHavwgZSp38faZBR1d84ELPfYQewPTQJT8ieuVKiVHXxQbZZ5MNVyNiZ1iUXiC8vZE
	 /irYEG289gr110JCSZ6w0o9dt9grXEJvBuhaMiVyAUXcwpYC4TvqyeU+ZIHjE1zYIMwgp
	 W2bNDlFaKuxw0uJnogvrGYcTx0c8QZxhm7LybloFNJxZPjDJwtLr8r325P9Obh8dGZeYq
	 1vnAnCI1Og+QlBmnjERFWjQ0AmHbZK3qKBe3dve/JwHUzBNunpCx16EziW1axTHvOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
	b=qLZtq3tVtpG56JHZO1qkYZgRQdAAxzQ+FjWaaj63XSGL9GqjIkgkbigxnrV0KlE0LZP3
	 +u2/It2qZsTWWmjt+htHGnfHYDVDzUUOgul/K5rAyQUTj7xRan6jEYxv76mdipSkl1P3R
	 MH31lEZKu51+N6AIT8nTgRpou+VQYSIEZ+R+rrKuASPjCmgr2yYR1/GcK5Jto9DmBzRfP
	 5SRpdHrLpnBztBNjkVxt5bSLhmFwwTxzsz1sbFKb7mlAQwcZZ+4hm0SBVGeTfCzuIdzzC
	 06t7k9N0nhB6A4gsuUlgDGBGe94cBgRhWI6Mm2JlYd/bwNr0V+mkkjCMCsI8i7bIRdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktzyezbn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPCtY8qw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A14606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 09:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktzyezbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPCtY8qw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jxgL1026207
	for <linux-bluetooth@vger.kernel.org>; Mon, 7 Dec 2026 09:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u8b2HdtQEhf9pj/bTZr9gL
	7aSy/jjL0zkqa/5dwLUtk=; b=ktzyezbnd+ctMQ68gXwnUXGXuuU+k9sP4xNGTp
	It/Yd/stLCa9PrxHQH8+eX+EsybyElPu9osnWzgw4BlyzKoVczDSqF9WsXC/j6DL
	n+3deeH31m+9UV0luZdKskr/AqBUCIl4Bd+fDpDD+0sHZ31qEINzUWZuFw4oxBkV
	xsMrYN/l+KrIGVMXQVdgt+JBSzcjBeb3tSb/7tUzsVUdzs+rL7CNqbPLdSUJ6x6C
	hjxgEab6g3qYfuwtBs8KVzY5eOkXQxkzPbZOqtxt8HgtpAesayjJOxKgxpB3ehj0
	UwmyCRF+OMOu9N8uuL72SUlkD5Duq5z4QPAkmhtmXD0Qa6CA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpnj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:24:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so587718241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 01:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635486; x=1797240286; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=CPCtY8qwXGWd/KrUGUMcy3AUD4fsjT5KlU/JA017iu0GARK5McK/32DTBkovS5sg7N
         tQvmLnd0AT+lG3VqQ5PxKowQz2m86WxOvyQnrQfBA5zr8ixMvNfqIJFRYBcnySlj9AjQ
         BjZ5xFQAyWuFjrJc4zWBJX7LM8INqjbSILVv03+uLvvLikrJcnorU18bH5319E5Wogb7
         CxnwfUoWyjx4NVovoGy2AR9F70MutTASRJfdnmCcn38rsnYK0bZBOVo/pku9Gxojp8Xz
         kBhj+262TG9X7fK76Uk4gHwFJzWG7C4sXZkmelXrgSxCbHkNJqvxAEUWdRlzgje0ZUjX
         ZAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635486; x=1797240286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=qp6X/pVs/Gd0eoKi/gpN7n3HnmnLACAvv6jWKA1KGEWqZcyZUkj+VN65dmouzrFZzI
         tnRQSwxcTp0NI5ICyjBQu1zBlLKwPCjy80iwKSgUoWHM0c+4DbA4WN2XBSXnGf1VWOs3
         j0bEbt5OouDly8AAH5sZyeXb6ClAxxvaJ++TOw9K4FoikEfnzKZgXT0Igm4hEobctE1g
         AMEKpn5Ivc1Sgjnbh9yTsN4lBzxb6cHN7fCD85bn36UXbTkUEzd2JZgvw3rQd1uwev7u
         L1Cb88eeP+vr30osDvtsK9UIRMCKzuvI38QKhtA0kiA10WQYe2b+3IzkGKzZwAmJ35bX
         nOFw==
X-Forwarded-Encrypted: i=1; AL+hErFc8nw8wXY1bfMEpsH2UqzOBTVUCcaVjA16pJgTVOkzpAHIT6nskdH464qKD38I0tIeiaiRlFKpZVu9HKhK/GY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl2bFWZKrh54GUBYBNfgeasvc5OCWfe/kZeGyjtlhgLlk9yXPy
	PylryBvA2jAzoEpz0bvc+1GhjHum8bdKC87VyN6pTBlELRAMrxsRWrnCmf+Vke4eLo7VXBBrK6J
	R1aQO4BPFZJ9utcxxTcTeKdbdnTcdPMlj0ZkTv7rEq1EYrtyy5rKWqSA7IzzM0qzBsgXqu9g=
X-Gm-Gg: AZFdTZdRJ4eurdd+u1U1SNH+8Nl5/Yc3E3Gro+SWFpwCNsx0LekWre9k8EtLuwd8AR7
	45gTuexoadlGNGoaC2pfDlsqZdMOwJc6aZ30EIfI0MXoBA2FQ13hnol/+owhOBJP3OQGHi3OYod
	9WIbgGXTzKEbLOj1qTSYFnXoIrngW0oHoZux0sLuUUgZM1/BWgCAb0JmeM/uNeDKBoUlqhnqj/B
	B5watI9O246dqMeHkaaQsITsE4YnRBJMZb9XFpKwdOdkVIZRRDPxsenIs45xnwOpZfAYor6yx9V
	nZ3qcgqBlxMIoxxqv14Jsyu00LAsxoKOzaD1FGGXNE2hVqlpvyBMyMnsuG3rL15lManu+ISYPw2
	VuwinJt26V3fxfHuXTKRI2CkkPaiK4f4WCuvWzOgv3iua14Hs5av4JoARSnYk7xskh7nIr/wYN2
	0i1lkaL34mfoIuFku4fgqXHbe/Ld0x79+Og+VvOsctO4xy7O1QQ/4SxZaRjLueZN+H2aAcBh1yc
	QToahy1kMj10e1/zwXtgyS9PT8N
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307427137.14.1796635485609;
        Mon, 07 Dec 2026 01:24:45 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307399137.14.1796635484954;
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v15 0/2] Support for block device NVMEM providers
Date: Mon, 07 Dec 2026 10:24:39 +0100
Message-Id: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFd7FmsC/33SzW6cMBDA8VeJOJdoZvydU9+j6sHgmQY1u7RLg
 lpF++4d5wKS416QbIkfePx/Hza+LbwNTw/vw433ZVvWqy7QfXkY5ud8/cHjUnRjICAPluI4vaz
 zzzFv43W/8GW0k4HIcSo55UFf+nVjWf58iN++6/p52V7X29+PD+xYd7vUjiOMPhcyHBwmyF/Xb
 Xv8/ZZf5vVyedTHUMWdDsVBaBRSZRIMXIpDY7mjmEPx0P6LUSWSjygOcjauo9izkhrFqmJdQGI
 /Ec2+o7iTgtQoTpXkGHTUIpKgo/iTQu2/eFUESGdS5mJ96SjhUAJgowRVjHAkcCyQY0eJZ8U0S
 qwnipkNTTLb1LvpdFIMNEqqJwqUjIsYyiQdBeFgIvg2O6jFsEtxoux0eD3nyBcBXevUfiVquHO
 wEkNvwngEjAjtdWMtWGymrPnBfxxzcqgdMtaGkxdhjTgZQz3niBjpkyvHWrHJEMSKkPXzJ879f
 v8HjA3bt0wEAAA=
X-Change-ID: 20260428-block-as-nvmem-4b308e8bda9a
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyXPvSNEYgr6y
 GVYMUXDUqEqUjFmcwZTU/flH99l3V7HDyviLNOmobUT2d6hn8XTOnK5zgH2quXAo64ZsBJPj50J
 O54IFZb+SAhvIzysm/tdMYYpuZ9o8GA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzrzE0Nlmq58Y
 IJw0z1zKMHoEkOM/MvjGXQW/ydltCc7NmJFPVEWnzGnzstfvau0QRvucF9d4NEminHZyKTpEKF/
 U0eNTcdNUOMp87HlnV06U/Y7dYUaNhwyuATiT8yEnfwUqcP2scE5icv1uRlyHU3vRqIRu2EsRSK
 uLEFvOuza+PJPC3ZJCI/LF6dBwLo8wXZv80efuA0zcmbjIoA1MV3Bb4qBWMJq7pLfhYBbBYfBdU
 jQVptG6ZVSM5L+hrTPwl4THnRY4A92DR5YEFs2tSie46o04cbLqBDaJE/kreHd8+an2U24Imzy5
 xTQj5HBVu3mAFienqpro2Bq1KgsblYNaWOSr2X8siOew3J7Sx9mti1B9bX7YykV9MYMv07IaONY
 tO5qQzGiE7EndbDArrmlHjNqRVGm/43/L1bYJUfXqDdiTQA7pVinFGaXxrgEL5R9umKrVhsmlbq
 sJWInHoK8Pkav0GuJ8g==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167b5f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=nS6SbYedgE1Ie_kpN5gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-ORIG-GUID: 6vX2aF9LgLB4_zLOBIrjY5GZVt3q-ICM
X-Proofpoint-GUID: 6vX2aF9LgLB4_zLOBIrjY5GZVt3q-ICM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

On embedded devices, it is common for factory provisioning to store
device-specific information, such as Ethernet or WiFi MAC addresses,
in a dedicated area of an eMMC partition. This avoids the need for
and additional EEPROM/OTP and leverages the persistence of eMMC.

One example is the Arduino UNO-Q, where the WiFi MAC address and the
Bluetooth Device address are stored in the eMMC Boot1 partition.

Until now, accessing this information required a custom bootloader
to read the data and inject it into the Device Tree before handing
control over to the kernel. This approach is fragile and leads to
device-specific workarounds.

Rather than adding a new NVMEM provider specifically to the eMMC
subsystem, the new support operates at the block layer, allowing any
block device to behave like other non-volatile memories such as EEPROM
or OTP.

This series builds on earlier work by Daniel Golle that enables block
devices to act as NVMEM providers:
https://lore.kernel.org/all/6061aa4201030b9bb2f8d03ef32a564fdb786ed1.1709667858.git.daniel@makrotopia.org/

Note that this is currently limited to MMC-backed block devices, as
only the MMC core associates a firmware node with the block device
(add_disk_fwnode). This can be easily extended in the future to
support additional block drivers.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v15:
- block/blk-nvmem: initialize the block size of the block device before
  reading through its page cache. A block device that was never opened
  still has the block size its inode was created with, which does not
  necessarily divide the size of the device, and the read of the last
  block failed with -EIO after running past the end of it (sashiko)
- block/genhd: unregister the NVMEM device of the whole disk once the
  disk is marked dead, instead of before the freeze. nvmem_unregister()
  could otherwise wait for a reader that is itself waiting for an
  unfreeze that only happens after disk->open_mutex is released (sashiko)
- block/bdev: test bd_nvmem under disk->open_mutex, the lock it is
  published under, rather than before claiming the block device, so that
  an exclusive opener cannot race the NVMEM registration. bd_nvmem is now
  only ever accessed under that mutex, so the READ_ONCE()/WRITE_ONCE()
  pairs are gone (sashiko)
- block/blk-nvmem: flag the firmware node of the block device as
  initialized without a driver while it provides NVMEM cells. The block
  device owns that node but never binds a driver to it, which left
  fw_devlink waiting for one on behalf of the cell consumers (sashiko)
- Link to v14: https://lore.kernel.org/r/20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com

Changes in v14:
- block/blk-nvmem: read through the block device page cache instead of
  opening the device, so that a read never takes disk->open_mutex. This
  also drops the per-read BLK_OPEN_EXCL open, whose only purpose was to
  keep other exclusive openers away (moved to bdev_open).
- block/blk-nvmem: with that out of the way, register and unregister the
  NVMEM device synchronously again. The v13 ordered workqueue is gone,
  and so is the window in which the NVMEM device outlived the block
  device it is a child of (sashiko)
- block/bdev: refuse exclusive openers of a block device that provides
  NVMEM cells, which is what the per-read exclusive open was really
  meant to achieve. Plain openers are unaffected (Christoph)
- Link to v13: https://lore.kernel.org/r/20261123-block-as-nvmem-v13-0-96ffe1f59332@oss.qualcomm.com

Changes in v13:
- block/blk-nvmem: defer the NVMEM registration and removal to an ordered
  workqueue, fixing the self-deadlock on disk->open_mutex when a layout
  driver reads the device from nvmem_register(), and the ABBA deadlock
  between disk->open_mutex and nvmem->srcu in nvmem_unregister() (sashiko)
- block/blk-nvmem: use bdev_fput() to yield the exclusive claim
  synchronously instead of deferring it through fput() (sashiko)
- block/blk-nvmem: sample the block device size when queuing the
  registration, so that the validated value is the one handed to the
  NVMEM core
- Link to v12: https://lore.kernel.org/r/20261102-block-as-nvmem-v12-0-f4a2a681087d@oss.qualcomm.com

Changes in v12:
- Simplify the series and remove consumer changes (BT/Net) that will be
  submitted separately.
- Link to v11: https://lore.kernel.org/r/20261015-block-as-nvmem-v11-0-f890ac74f87d@oss.qualcomm.com

Changes in v11:
- Rebase on linux-next + resend
- Link to v10: https://lore.kernel.org/r/20260806-block-as-nvmem-v10-0-be598b2a5606@oss.qualcomm.com

Changes in v10:
- block/blk-nvmem: simplify read error handling (Christoph)
- block/blk-nvmem: verify dev_t wasn't reassigned before reading (sashiko)
- block/blk-nvmem: drop __free() cleanup for explicit of_node_put() (Christoph)
- block/blk-nvmem: init static nvmem_config fields at declaration (Christoph)
- block/partitions/of: fix fwnode ref leak on skip/abort/error paths (sashiko)
- Link to v9: https://lore.kernel.org/r/20260730-block-as-nvmem-v9-0-f72935817dbf@oss.qualcomm.com

Changes in v9:
- Add nvmem support for partition blocks, not only disk (Christoph)
- Prevent concurrent exclusive access to the block device on read (Christoph)
- Add comment about nvmem being a side channel for block device access (Christoph)
- Link to v8: https://lore.kernel.org/r/20260703-block-as-nvmem-v8-0-98ae32bfc49a@oss.qualcomm.com

Changes in v8:
- block: Fix bdev->bd_nvmem on registering failure (sashiko)
- net: of_net: of_get_nvmem_eui48() now also rejects all-ones cells (sashiko)
- Bluetooth: mgmt: account for HCI_QUIRK_USE_BDADDR_NVMEM in
  is_configured() and get_missing_options() (sashiko)
- Reword blk-nvmem KCONFIG help text to satisfy checkpatch
- Link to v7: https://lore.kernel.org/r/20260701-block-as-nvmem-v7-0-3fe8205ef0a8@oss.qualcomm.com

Changes in v7:
- Rework bindings/dts so that the eMMC boot partition can be a nvmem fixed-layout
  and not a child of fixed-partition. (Rob)
- Add Support for fixed-layout as the nvmem device node itself
- Remove "block: partitions: of: Skip child nodes without reg property"
  This is no more required in this series and will be submitted separately (Rob)
- Add missing linux/cleanup.h and linux/device.h includes (Bartosz)
- simplify nvmem_register() error path using dev_err_probe() (Bartosz)
- nvmem_device forward declaration to blk_types.h (Bartosz)
- Add hci_dev_get_bd_addr_from_nvmem() kernel-doc for return value (Piotr)
- Link to v6: https://lore.kernel.org/r/20260629-block-as-nvmem-v6-0-f02513dcd46d@oss.qualcomm.com

Changes in v6:
- blk_nvmem_add() returns int, error properly propagated (Bartosz)
- Redundant if (bdev->bd_nvmem) guard removed in blk_nvmem_del() (Bartosz)
- Size guard changed from UINT_MAX → INT_MAX to avoid signed overflow in config.size (sashiko)
- BLK_OPEN_RESTRICT_WRITES removed from blk_nvmem_reg_read() (sashiko)
- Link to v5: https://lore.kernel.org/r/20260612-block-as-nvmem-v5-0-95e0b30fff90@oss.qualcomm.com

Changes in v5:
- Fixed ath10k binding issue + extended commit message (Krzysztof)
- Moved blk-nvmem handling to block core instead of a class_interface
  This allows correct/robust integration with block device life cycle (Bartosz).
- block: partitions: of: Skip child nodes without reg property (sashiko)
- Link to v4: https://lore.kernel.org/r/20260609-block-as-nvmem-v4-0-45712e6b22c6@oss.qualcomm.com

Changes in v4:
- Fix squash issue (dts commit incorrectly squashed) (Konrad)
- Use devres for nvmem resources (Bartosz)
- use __free() destructor helper when possible (Bartosz)
- Fix value return checking for bdev_file_open_by_dev
- Link to v3: https://lore.kernel.org/r/20260608-block-as-nvmem-v3-0-82681f50aa35@oss.qualcomm.com

Changes in v3:
- Fixed missing 'fixed-partitions' compatible in partition (Rob)
- Fixed clashing nvmem cells, document calibration along mac (Sashiko)
- Remove workaround to handle dangling nvmem references after
  unregistering, this is a generic nvmem framework issue handled
  in Bartosz's series:
   https://lore.kernel.org/all/20260429-nvmem-unbind-v3-0-2a694f95395b@oss.qualcomm.com/
- Validate mac (is_valid_ether_addr) before copying to output buffer
- Link to v2: https://lore.kernel.org/r/20260507-block-as-nvmem-v2-0-bf17edd5134e@oss.qualcomm.com

Changes in v2:
- Fix example nvmem-layout cells to use compatible = "mac-base"
- Squash WiFi MAC and Bluetooth BD address consumer patches into the nvmem layout patch
- Fix possible use-after-free in blk-nvmem: bnv (nvmem priv) linked to nvmem lifetime
- Simplify nvmem-cell-names from items: - const: to plain const:
- Factor out common NVMEM EUI-48 retrieval logic
- Reorder changes
- Link to v1: https://lore.kernel.org/r/20260428-block-as-nvmem-v1-0-6ad23e75190a@oss.qualcomm.com

---
Loic Poulain (2):
      block: partitions: of: Attach partition fwnode to the block device
      block: implement NVMEM provider

 MAINTAINERS               |   1 +
 block/Kconfig             |  11 ++++
 block/Makefile            |   1 +
 block/bdev.c              |  16 ++++++
 block/blk-nvmem.c         | 138 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  21 +++++++
 block/genhd.c             |   5 ++
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  25 ++++++++-
 block/partitions/of.c     |   3 +
 include/linux/blk_types.h |   4 ++
 11 files changed, 223 insertions(+), 3 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

