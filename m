Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822982;
	b=rCk6RoCG9iqY3WBRlYolgTa0edOFo83d3yqUCLHjt7tm2ahJOC9kM36TmpDi2lC2NVWo
	 T6foCItHUQ4k5QiTL0uyJjy40tanoFL6HGTzr0oSVmRlPjM4DyLGhGbBUWaTZaLwTKTaC
	 jzhSSzcHjSbxO5DStF1bfopqXSrpF6n12LsBBcaBsBBluMCFk/gKGKDzlI9T4XzHRx/Rq
	 odqT9MB19E0GwvT7uWmrCPx4G5mfarR5DgeXaqw/hkyAlibi7umCV3ad+Jy0HsbpiDHAx
	 9ssaoMn5b0v+GCebtVVP2SFUBZ/Ow7QjVEy281WjJaoXNDqnAzqj6+DPQFOSdVtKMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8JxicTl6PHuiwOlFw7pYv7osJIUHee6MKe12lJJpckE=;
	b=c9JHUJt7XmXqcVnP05dpZ9YV0+3QlFvs9k/N1rXQmlT7lljzHeTRbGhSTZLMXfR8iBQJ
	 4E/ClCSvLIs2ogoZPCbGjzPS3J2BMpX5M4QOECqYLFA230cI+w8Y45+wt/mAseASRNfyw
	 VCUQF6T3vV3C5y16WITNttfeYeqA0hupVdXgsolt6e4u5jChKd0P/tlxkhhdFFmqku65E
	 RRWMw/zog/Jd2evG8b1LLueRmyqETmiBu3mHQHz21e5HWWArpYiUoaT0UxVD4TGkh+70M
	 R7I3xf37kVMGzpfGdXSgw8GH266CRi/ZGVCIDCgtyniTSqy8tOOR4ukoRYNBqEQSH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5uhmCJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=be+4tE7w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8A6606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5uhmCJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=be+4tE7w
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT5SP010062
	for <linux-bluetooth@vger.kernel.org>; Wed, 9 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8JxicTl6PHuiwOlFw7pYv7
	osJIUHee6MKe12lJJpckE=; b=c5uhmCJDshgRDqpkwtnHghoqwcfuy6G2xpd15s
	YECeCPjG/UdQ0XuGq2t/41sb9/lHC/zUIRWaD0lNUSaeFjuT7oDyeQw9cc4aEdgd
	UsZGGsHS6FWrGjW/3NpET48/VEMBCMN6ZNSq6S9MkPN8+UsVsF/jZO0TrN2G6qPk
	G4RJV0Gsjzk3NM02iQGEDIIlB5Ko38mdXKIbAQ7rz31fMbpZKAAAW+rU9TVhtq2u
	T2X9ULXUyxq9Kik5FLb1FZCRsjy5tCz+hhsVe5nqkiWYbCOR06tcalI1RC0RSIy+
	ec0ZylOtxZeq1KD0HXECLMhzy0lQqBKXZbiG1ZY9VGPpi2mw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918mae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso14835041cf.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822980; x=1797427780; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8JxicTl6PHuiwOlFw7pYv7osJIUHee6MKe12lJJpckE=;
        b=be+4tE7wN8SNH1kcm3ygyIIZlrBgUBhuJJPXIEyNuhu/LIFnkhao07XEPm2eVpQqOx
         kas4GUHN18hXQZLgFzZavXX2gz2/OJfw8g9c258Jf1YlQKYG6CWDlphNobZPaBrm7CPl
         8KRXzJu3OJWFh9hDJbnk58zKcz8Ua77/URMd3yJckCib0pXUbDD3KR2SFo/ELqdOmIqt
         CiZAv9daUEJqbXqXeioXmxhzIhXZ/paM0HIo1HynD3+ur7ge+8K3+oAHOXf2e/7NSmje
         ZQcgvjsTzLpxO/imNBV9+vAusLoq9x6hatTshHqDXKJ75q8uvZIgdJCnfyqvFPxvaQZO
         mnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822980; x=1797427780;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JxicTl6PHuiwOlFw7pYv7osJIUHee6MKe12lJJpckE=;
        b=Uu6AVQfb2Mtb4EerLQXRHJfQiNowZAwg53FLnx9n04MXndKsGABbsG/rKg73EyysiD
         7rK2XFn4dNw0HLDRLfWFshq2BSAgS79cM8w+ihjuwjm5dFebAoZgMgVGoD4Pyxpo2/nR
         id40FLkYak9/5kxi6y9xjAue2TYUgxGBeLPBqj+VL5MN8S+tM1UlUOxDV7QnYcqUFdWI
         WSjmkZvEDNfMWfdVtDZHuwAI53UD6mysZv1O95VyAb3iBTqVadj6hXR+B92bS3E1yeZf
         o8y/tCTUgUol8Y1H6PdLakXtrbrr5sGqXLtkBaVCQd0Gm40GI46DD96mz7gyqsEIfc92
         82oA==
X-Forwarded-Encrypted: i=1; AL+hErEEKjYq3scvIlypOBLu0/ELdQ9BU1Tc6Xm1t5Cetl+vib9rYg/0QIe9zBnLsh3pNQWqLiRzGTwFd58YX2GZolw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dkVY2F8HbLqu13A5OS3W5NHU6bPul8GOlv3GcQAX7kELLGX3n
	416rvIlLBe9HMAWa1XwQSISZB4u2y9t4vCj1q0c0gPvZI+zMQR5Oqf6cIvwEyOZ6X5i1OfeHS5G
	M5Fq0zFhFcDo31Uq4jYs/iHEre7LiOJb6nqIadDdN3RjICu4qFxIU0pV7yCalIIttfzZJ6GE=
X-Gm-Gg: AZFdTZdchiWSKZugYtUbx6TCYu+sD1aQgxwaRns0c4+cpMrA21X+lMTMVNW3C5ck2UT
	wsGtNEpYJbn0B9ag7MhAdb5EkAoMDWfEdOQmMQO9oRtNoqfQThvNAwVsHx3cFtA9hMp+HVsLRN7
	J1UJel64M4vIOYbull+cj7oMU0HkBXIO3O0ErcC3ynTKlBEvsatmLdmY0/tnHVtyeIw70PnrNK/
	voOyVg+O+7pycNzc9VKW6Q7dP37z6lq5P4r/4Cuhybn7FmTQGtDmdibY98bXGSogzsox02ZVVr5
	AvBtqG6R5DmG5LC78elq9dNYSyzxEc1p1PWfEaAYrtNCzQg6emy36BZd4amIpeV48N06X98c7ZH
	lVF4Aky/rVew1UIA+rhJeLLgG+dvxMWjoKcxvN4jQdVtRaKlOtbv0bAKPPVLCy2NvSNCt/RTGoP
	lQkARcokpjOO5pPRjan5WD+HZbsx2/e449TI5Ahccgpu0Vz5mI46C7JILZWnzo9Ur7rEKITXpBS
	jcF+rpRAutL0ojuL3x31hsh7dX/
X-Received: by 2002:a05:622a:1ba3:b0:531:2eb:be76 with SMTP id d75a77b69052e-55e67b4281amr83482411cf.22.1796822979947;
        Wed, 09 Dec 2026 05:29:39 -0800 (PST)
X-Received: by 2002:a05:622a:1ba3:b0:531:2eb:be76 with SMTP id d75a77b69052e-55e67b4281amr83481581cf.22.1796822979183;
        Wed, 09 Dec 2026 05:29:39 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v16 0/2] Support for block device NVMEM providers
Date: Wed, 09 Dec 2026 14:29:34 +0100
Message-Id: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL5XGWsC/33TzW6cMBDA8VeJOJdoZvydU94j6sHGMw1qdmmXB
 DWK9t1j7wUkr3tBwhI/zPjP17DyZeZ1eHr4Gi68zeu8nMsN2h8Pw/Qaz794nHNZGAjIgiY/prd
 l+j3GdTxvJz6NOinw7FOOIQ7loT8XlvnfTXz5We5f5/V9uXzeXrBhXe1SG44w2phJsTMYID4v6
 /r49yO+Tcvp9FguQxU32hUDrlGoKEnQcc4GleaOonbFQrsXVRRP1qMYiFGZjqKPSmgUXRRtHBL
 bRDTZjmIOClKjmKIEw1BGLSIBOoo9KNTuxRZFgMpM8pS1zR3F7YoDbBRXFCXsCQwLRN9R/FFRj
 eLrF/nIipJMOvROOhwUBY0S6hc5Csp4dDlJR0HYGQ+2zQ5qMWyCTxRNGV7P2fNFQNM6tV/xJdz
 JafGuN2HcA0aE9rixFiw6Uiz5wX8cdXCoHTLWhoMV4RJxUIp6zh4x0p0jx1qxiuBEi5C2U88xR
 6f9MbF2rBLHRCAg4d4/db1evwE+iYHRlAQAAA==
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
X-Proofpoint-GUID: 6HB3APTWz8ffYYudxeuK54aGvlOJPcRb
X-Proofpoint-ORIG-GUID: 6HB3APTWz8ffYYudxeuK54aGvlOJPcRb
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1957c5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=VRkJMNUitmP5O9H-TA4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX0fN/vDWFkP5z
 /eYhjXbJEn8NZKDmTBSsBqjl7UyxYKfNEeJF7PbC5PJRv+TZUawGRX/MzoYxM3LCxZFcDYisTt+
 aaZjnh63FTBydBGGidI+Riw+L4U26Ow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX/nLBsIY3Y44L
 2XK4PU1J6YfrTrO6wg7DwsmdgxAAj91/A01fuRfZJ2yvhUkuQ8D52hIKv1EvIfOXBPTb5phtF2b
 fc9HJq8pi1cJgMSWI0Hwi7mn49MUQu7Hv6CaAoL8VQUkcjFWFUSFdyEx681edeorOTGl6vWMQdQ
 3SffgsP/5TRbuMT3GAXEu3ehKRmNzRv6ovILLowTx5YgX9x4DjYLYs9qDVMvbpuMLEF4t9t2Uz0
 zCyQAdhwrf31w2ym629GWBDu3sX0eD6r+OrOZZRvA28O7GtXXrJUtPXBpBo94BksW4lc2CpKoIi
 xixmdEVxpgb9gwvfV3E6YjqMtPqk9uK+NzotfSghzYXB+YViWVmF702NzcxWUEGtpvcTRxHVpSj
 Dnt7yITyjAbWn4ICfknN3WTN07H8+iY5tzHlS3nUZfjvaJ3kTO/2gmMCgZX8yCHL9sL32S1s7FM
 vcLfI0w9sxpGnao2ApA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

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
Changes in v16:
- block/blk-nvmem: read with bdev_rw_virt() instead of through the page
  cache, which needs locks and a stable block size we cannot guarantee
  (sashiko)
- block/blk-nvmem: refuse a block device whose start or size is not
  aligned to its logical block size
- block/bdev: bdev_is_nvmem() becomes bdev_overlaps_nvmem(), an NVMEM on
  a partition now also blocks an exclusive claim on the disk (sashiko)
- block/bdev: test the overlap again after the get in bdev_open(), the
  partition table may have been rescanned in between (sashiko)
- block/blk-nvmem: refuse to register when the disk is already claimed
  exclusively (sashiko)
- block/genhd: register the whole disk NVMEM before bdev_add() instead of
  taking disk->open_mutex, which could deadlock add_disk() (sashiko)
- block/genhd, block/partitions: attach only the device tree node, not
  the firmware node, so that the layout device can claim it (sashiko)
- Link to v15: https://lore.kernel.org/r/20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com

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
 block/Kconfig             |  11 +++
 block/Makefile            |   1 +
 block/bdev.c              |  12 ++++
 block/blk-nvmem.c         | 175 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  14 ++++
 block/genhd.c             |  13 +++-
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  27 ++++++-
 block/partitions/of.c     |   3 +
 include/linux/blk_types.h |   4 ++
 11 files changed, 256 insertions(+), 6 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

