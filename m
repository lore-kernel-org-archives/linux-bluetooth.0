Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489923;
	b=sHQepMoFGTdFYlIZT2OpN4xeDXLLVMW11VRLc0E0qVBpOKNTOBrYjfaiSuB3rNfrgWn8
	 atYs1vncjWQmKYorQ1ufkn1yfxZJDFMQEVzNLTCBNXAUHVMasgIGVUKMs1kYucQCTBUd1
	 gkVLWAZidBRmswA5AfL8kwF9vG0YA67dOwN07dHWKYVUG12AZv605YLyjTpQDAzILtma4
	 o4XmepStnPQjj30ZX4vzcm/ySCp4ESTCQ95wdZzDeiGuY2vrhLxT4COo6laGvHJGTpT45
	 5Tzrml+qtcjI/mT2YB4S7STV3ePE/dBICzwgp7AvyFasCERCT6WI56hse6zxRsXsZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
	b=d1euY0REccYAgCyl+B7GGXBXASHW4VxyO+QnnQDrmWWfpRf+yjZy0bEkmMMOuIDGl2Vd
	 QKZFSjZGO3cGaQXws0p5XV+IkXU2Axe9mPi3lgPCUyh9+fU9xEmo8ERvxM4HugV5LtEAy
	 nb4AfSlbdHGe9vlLNQrwqni7x3XKMH0kC+dzgVjDwnUztUpNMqSlUc3CG8DPmmP3EwtsM
	 vVgH8cCIHBK5CyQLmwkzjQG7FNXYgtkuEYo0p+W/VQZVyUmw3g3nROTTW9lj9N9jfk7wh
	 u7al1HFQnnnho5LboTdXWgUDm/nwSCZWZ4xyyLPTOF1SwX8atBh8nXrRh9jy5Xl1A0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD1A606A335
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD1A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJppeV2204454
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=; b=LJtH7OaMHSVcvwWK
	sN9Dyj5lc00c9sLgGcR4tC0mQfT2D/ewaN1ymanijUiOcK6BRkYicMCNQgQzy3H3
	gIrYnu06PSOiRDUA2jaYFlRqTTWsFyt/Z438ovjLBKye35H2ztUK/bvv073/vXRL
	REGzSjLVm+Rd8Fz/JFoC1WR4DIr1HWMcRFGYiFB/E+FA0mOnlV5q9JbWoFTS5J7C
	PoGL9l98+4e1GbX17r+NQuEeZ9Ro81XEl+imWe14FTV1rpak4aw4KBaLqQAw61mw
	Jtx+ALqskIWc2iYAOxLx33ajNHrIR9adgWWlNgdh80pEsTSYMua7Quzlxo/rrHPJ
	elGBPg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn1gw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1029497485a.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798489921; x=1799094721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=QkJcz0QZ91Bpe/+FvgGeLDpO0xCgn6IVBDk2YJZYXPnYOF+5nL5vWP9dclFfrZ39+2
         SRpIlR/xecwtNrS3/yQb3tsfXZ9u5p7BeFzs7DM0CKooBx7aMouT1Ew3wOWhN243rh4D
         8/iFsK1CdGR96UOT2BNLzG7PMtMtdwCHtrtd1a9gti13ZjSKV+7GqND8YfRYsqh1hN3U
         4DITv0xiXBH/NBKxbqVY326+lesOnsZLg9sBRNMwq5NPRgFV8cL0m9/eoWkQvSOraqWC
         9T+kF4IdQo8piQ5xG8RV2E/Nm4Jo71tRnu6BGj0HGbXeiUEp+c+m/xX6w1nhIGIoOHPL
         uHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489921; x=1799094721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=ze+TjrZcImQbhphvl+ml86Y+/b23mLnlCZYyIn/IqhquLh6XB+kGJw/TkkIv5NfL8X
         Gp2PtCOUvgwuIl6get1VlFHK87DmTXFeuRVuLA30DxPx8SDJblrPI7/Fp0abVZ+GHcQ8
         AYyhRRw74aei4Bar9lSXtYlGwu33mYsF+eXzhbHUjeS/V9PH32b7X8RB1Aq3sLB3/9U0
         PfecD7rT2uRMl8jK6Ad6ubcmivc+H854s7cZK1uGNc3/IOqOWEn4uo5sivfvh7eDqo4P
         9jc5VIELtIYjyZy9H7zjmiOifPJMWjVSDdcq1gkzZUGAnl7d+V2sci5dX7h9PfJq0nTR
         Y79Q==
X-Forwarded-Encrypted: i=1; AL+hErFzlTiwP63DndbhJPV4OHAz7a8Ij3YJy5wLJ345MgLCiVZmAqSiXddVmrt2d3zj7HpxuoniyiMsUS3jGuYfBB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb9Ua8Ijz+SP/VxhjSksxZ2pX8et4Vr/szvh78FxyPz6BEszGP
	OVsZ+wCaRdXulEMLBm6Irf4eqa0xmLOLsYCeQbeuExRx7fNFoX0PcXPJg+he24+zYecEE+cACWD
	aY1uKP+KsCgowZp1BlAxS5tqL4J4LBLq+wb05ZMXSWzIeepwH5n/KwMxacAYUnbXhuUWmpzQ=
X-Gm-Gg: AZFdTZeHNAj0Zx/lkvbDDZ8k+vJlfBn2aRwUtL2Vhum2yr2uOmpkn7MMkq2AfJvNO5a
	suBKxl4g9k+JExgh54hss4gUCoLk0pkiqyXrerSeI2NrC2RDmJqwrhRMEggNoUvYIQx0lpbcv58
	ifInMscG+/p9EBWFcKbz5jSFsvZiRVBbVeIkc/naE8NjwxkNGHkbu1vOJwlR5O8aVsGEOXAs2Ef
	BtIdfQh3HOHU47MaYmlY0Z+iB125Hyw2JNgqKTAOkU9oLLeWRTiF4l40asIR51MunEEYh+P7OEL
	RamhPLELNjhmfwqTIuGKvGg17T7wLkUrlHYVzmq5aia+//2EwUKS2RRQ7MR2qVsC4A5fM9m/FOH
	E8kP65iiSXKy+6PQKDMnjfBJJizXTEuBOEeMHm1gsdIU/HVxhhVOsmFJAkLxqFizWzxy7MVtU5f
	YiZVc62KqSeQki1CEt2uHeWWPfVKunYAxInia7gBB91L5RCExFJTj5VKBXZ1hhLuP92/sscdLIy
	TEq7gY=
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472652985a.42.1798489920803;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472647185a.42.1798489920246;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm64748637f8f.56.2026.12.28.12.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:31:59 -0800 (PST)
Date: Mon, 28 Dec 2026 21:31:57 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Message-ID: <azLHPUTReJ4E0tVj@tern>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX5LL52sT249gF
 Va8UYbLc7XiABm4RYIxm8aKBjOeP7dFiaHeOkRetaOmNTXUY5EnND+0uxco9dAy9+qWv+N1ugAU
 2MF4lPQFTnnnze9u8TEjjREc0cfqpU5OJoVb3V5Flp3kC6N9LyKLYrr1k2UyedMDPjx0Ig7FXrC
 CfvdHBClDF8rfuhPWqQWmAJ0YYEpsQ0iZEKi3q8Ztrije2UWTFJv+SWnXwDQFMJseDP1AVqf2SK
 KR6twhVEErUQfIO/Anu+vkdsvDz9WuxxR6gC0e9ei0VAS4hl2GsU8t45mhiFZFTCnNyaNkUtWuo
 /6KduBatcnoHcO+hh8OvH7tzLr3E9wsl/NMB/lR5FgrcVyEaatKMBAq9LZDPc9q/aKDBLkOsVX7
 OaiDxmsNNiO33WzuN0l8OMITbicEhJ8jSFQoX+KB4hcsuJw6n2fI7lIhS2qjt//1lu9+t9Of9mH
 dFpWrmHASP9w5ZOZcJA==
X-Proofpoint-GUID: EBvsF_uVelliCaWfrPGsLZRX9NjsNNZ1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX5T7gXu4AMz80
 gkz/s15boH/WpbrwRddEimQM27eAUX0aK+Kuf2nU6OEO7LTkPtFXt/nLxx/V1cdM0fi392uEpD9
 VVLLHQtTPqdj3jRus6H4Seq3Ey2bfjI=
X-Proofpoint-ORIG-GUID: EBvsF_uVelliCaWfrPGsLZRX9NjsNNZ1
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b32c741 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=oUbFLKuASIDPmWaIcZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1011 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280080

Hi

On Wed, Dec 23, 2026 at 02:11:57PM +0530, Wei Deng wrote:
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Could this match on the subsystem ID, like the other Qualcomm entries?

QCC2072 also exists with Bluetooth over USB (0cf3:ea00 in btusb). With
the bare device ID, such a card in a slot with the UART wired up would
get a serdev and a qcc2072-bt auxiliary device too. That is what
a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and WCN7851
UART BT variants by subdevice ID") fixed for WCN6855 and WCN7851.
Sashiko raised the same point on this patch.

One ID I can confirm as UART is Foxconn 105b:e14f, from an ASUS Zenbook
A14 (UX3407NA):

        { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1112, PCI_VENDOR_ID_FOXCONN, 0xe14f),
          .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Bluetooth setup over UART completes there with the earlier serdev-based
patches. I have not tested this series yet, and I don't have a USB card
to test the other case.

Which subsystem ID does your lemans-evk card have? And do you know which
other QCC2072 subsystem IDs are UART variants? The ASUS Ascent QN10 also
describes a UART on its M.2 Key E slot, but I don't know which card it
ships with.

Best
- Loïc
