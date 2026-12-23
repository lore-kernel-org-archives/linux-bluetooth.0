Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015342;
	b=ftko/+UezRcKuijBRKeOm4YQ3EGnwRvZsJt/yL1WcGxYAFoMwy3Tqp8iHFunmKGAInEj
	 Wi3Z9d44digk0JOzwLRjwHiMNegyYs4su/A92uw+tbndVi5jLycxjJm13lI3w6ms3Ix/o
	 HaAL3jWQHAH4A/61hoP17mDOrYwQSjkNqLny3jFuwbAtaI6ulPOVTm9nT2zSojI5XBMlA
	 JO4hfZ82FokKjWIDT3M1QdTMPl7lMBN54urPtQT+bwdsGEH8dIhjbXZ326Wxwiwi8OaZn
	 ovdqE4utq63nmqFkCEXEQ3DdejO3kpp+1S3EOgaG6yVIlxzcT711UzY0Ls1paokCltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
	b=ePAEeE6t0u9tt4IYKLItn1pXjWTGXSEJT9dnFpqZUvimrZNSUMmyDCWtOqnqkNhEdpPj
	 6CxOjRwn63CHdtXIGMxbTKAfJEToNc7ksj33vS3NyvfOVVTVK1f/CcXx7zPAJkU1CLd6s
	 PsUljqtJtC5Y2Mbdu5JlZ57uhhb11BosoLcMSgRW2rcjO9KPgkMdYs0m6Ie9bAu7oG/rv
	 4ZQHc9YNJV1YLylhIzftTSJaMJpk4T0s1sHJF/4nFmory1kniueoTmYYOlJGFg/POUfoe
	 jdJNDddyjeBDIoCNcLR6E7D7SWeM0UeoIjytaRbLhInontMU8hY1Hd1nQYSUkOh2ZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643B8606A336
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7oxql4111495
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=; b=TSnMtq8O/FJKe0Ge
	U289AMiGSIBH7SW52tm6AJDgik4mRYwt5TWGYw8R5tq1vaT/fhyXOyu124To5Df0
	7FNIIuPJtaJnNvsXnn5/Q81nd8P/i/hJ5Rm4ynn+ZWhKZxljHvmT6D0I3OxZKN7Z
	jCvurpgwklxpDVNUNZLb/Vs2vCwXlwE0UHO/EJXNR4yXTZpUHX2N6+gSGa8GcEKo
	66VQeKCtPEweo7sRDDfPyK/yG8/E5d2eS27lBztaCMbnCM2fMrx+e1ex2kF0c3Hu
	Pb6whSVKVo6LH0tBcbQa7VsdB7mBlCfSM5fAcd06E6cxNU1wV3kd4NWMQs19QTeK
	rtO1jA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmquh0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ac92a9120so231071eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015341; x=1798620141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ITp7J0pQSweSyIo3CDnOkI1lCYutndqHwr0MpZG/ziK4PCE5nKgDJS5UjM5LMjGaPw
         Madj+odRrGgoMRXo00HVqVk+/pY6yitVpjRPhgVuwITk6sV0dfyQaMFe58OyXVWLP+Bh
         1+72jL/ISMQx1uY3osRvd077UQn1tC3D7xd4a4JL2n6pKRJOq/zi1d3M4mv44W0h+knV
         7hAx1sXT9mPrRLDsD2tRMKnLIKaLatdDhlhJpSSNAEM5r3IsOtcVXHLYuISrJU68XuVX
         uzrkLZuKx1Qs4TXkau9pZv6ck7IKRreC1uBjgXlCe3klKlG9iT2BkpUGJUMWmRYnO/bm
         JHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015341; x=1798620141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=IMkbocHr+6lZ09lgev4PXskhGEapB2ZVFzxbzJ7mFvVDMDWvMmgPB4axs3ac6IvWn5
         7xPQgBhh3z4Lc6g+2RxCNQRh04y5BK++rmr49WRSiei14c+psBI5Og66D8xZayvQJhxd
         0lzmEioFg7P0SLGPZGYWK2Ipykyij/toIV2biqaJ38U2bBa1Yx1OZfpFvSExKduPfsvH
         SNQQi61ot48IFqYqvrT+s1MikZZabZPZEuE5okZ+08iOjExnnC8XWwg1WJZf/WTRBiHy
         REQ4337CwLTgQRO+YJZXPLv3UZSv3RlctytttkCJtFzDWApl4sREe22nBf+d4hIPCwME
         Q1SQ==
X-Forwarded-Encrypted: i=1; AL+hErGxXnuA3Oomctl0KMNPyjWGG63awq9SwYbwux3CBFTSr6FEuTWUQQBjB3/czO8x3cYunTUtEesRtRvOwPgybro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvy/8Uc/Wt3aUs/Vm4K1Hd38d+gGjpQVroZ3p5rCPNij6MHGQg
	hB0KSz4eN6uirA536XNh7z0Pd5fwqrSPpHtOQeUefRyjR5/4mN6QiR3JzBuCA6kKQEGHP/EJ25D
	E5izB5spoa6mP/Xkpf88PmZaUDkapmQkW03kLQaw+GtcbtDvbP3qzyDmi67wR13k1enW1rok=
X-Gm-Gg: AZFdTZfBOhtl54+GuwKPorc0sfNof7k1LfaLit4Yn8uZhjFnE9cHgR0XABNk+mcHzNt
	lVwclCRB85vm7ZVqa/xwYlCTXbvXjOzVX54xw24r8IFt4jDVHzvTYHq13z210xnnt4iY024r8lw
	u44ax4vTSwY2ilnVLTwdG9rEAU/2lx+ZkKyEc5HhEJmAX/WohBecWJna63n2nF3Iy+nxtEKMBvO
	iHv2VUmfIOd8rxoDoCpHHB3PqBh1e4uCXfD4Xnc3fsDeDz592jrbKpR7qafT9t2CwH1M6FEk5We
	/dy0EZffvO89eCMDhaVHRDap1I7pfNXwy4ssm04i2LjWbcL2684LIAZY7C+35YV0nd5RRuoqglZ
	u9Lnv02pOMgpPscLOHC4lgg1ZgTttn/xddyHVuvqTiIzD5lvsr1j0GBDG+XanTelPzYMdYrEylZ
	hceZ8TBZs=
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944743eec.0.1798015340936;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944689eec.0.1798015340328;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:57 +0530
Subject: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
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
Message-Id: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: BOjl0vTeIYIv4Xa2jadkluI0UwPFpQpb
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b896d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: BOjl0vTeIYIv4Xa2jadkluI0UwPFpQpb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX61yBpT2npigD
 tw79lkGC/ADRTm2eRSXnKNhWpwKyC0ipPZNBfzcy5aSZr93F0suvBcahdFsM5QIVGznUy3MxIQL
 GDrHDDdy0pwNlsoHP33UG2YFhHw1oHY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX8WdF5+ghK9iH
 5sUnIj2KzoSnWQHGKoZlFlDoKQ75W+5lzZMJ3/Trvdv4qu941w/lLSWjNRcwoli8oVwIu+5W3G4
 z62ky7qhx4Aw16n9LCCPBoTa0hDKMtJ8Zgj7MSwYHa99etQJnDkUKJE566vDIE5s7kyONzOx5OD
 iWyr+D3nsxnbcqzkMWlqnVsGmaUXi1HDky1JHkRqDxyop+TvkkQClCAoryOmAFvlPofnR47//8a
 6f1tMBlYxgBd4RdS0yWo4g3N68Jbwi3Ch31hPzInyqXmHHgJRTK8U1p8lKFfpc2GY+EgdCAtNNM
 o3M3KeI4NSZ3Y/nEVj0Mep59pjhvrv13x6JNrjNO5ipEbmueOXa7lEQHqocLNwodaLQ5XdFOTUv
 Dw5g//d9mySUqCNhEiEZRIw1JqrEIafCFnGN5B23ct9x5Q/hVHS2MB7KZjFemFNRCuMoTJKNhRD
 cDOYqZWEv3yF3Ga8Qnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 43eab3582d53..8f036eb492d2 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

