Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810398;
	b=1GTu/NNK5JBq30V3aW6q+/RkQwCo8FlQo7j9RNN6dsaeTLPdmEN55e37+sk+o9fhGMRt
	 33z/7W0sGM4bmqF4+a3ZKEHYYIzrs/kpHEQXpQdGyog4BNjkb4czd5z+6iX2+ANfMZHpO
	 6WMGnbSa7P5NZzDFee/EOZpSyUV02qs7uVvxrxOJfj7mw3cDwf61suxJ57ZSwoRugKJqS
	 MN2YqGc2FlO/Xb/grqe0BS0BvCV0vULa26qnnk3AVnbO9nxQwWKYyrT1/3QqGqYPgkTiQ
	 cD/gXOf7NCiQzR8wzN8Aem09gWZp/I3bB90XIUg0g1xrTdEcs71rsoxxDbr2zuNU4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S9Nu+P0H6IbOIFbO+wASejPtY2WdA//uzs28ZRDp4RM=;
	b=4BDw1Xw+UPXGVRBFf1qfXC9ddcDeqiZnIQOeeasct80ivynz2TKIzaK1qCCajv1tyxQZ
	 MJ27ok9Lv3xGsuNvjsxteIyxWoZU4iBol4cIW+5VkD0zVbQjejTqWYdXuta54A2snKrjz
	 hYsrjy+sOxUo6O38i1Rz06Ui/kcLfs+a+b2iUPTYyJiDODjSSEH1RHYT8uJgdUqmfhbuC
	 QwAp5bKrvIw3kejCPrIMiMVtnKVWxOHp9v7bd/SlDKLrli5FQKHY4uZPNG70JP7j38lW2
	 hr3neMSw3PBcd84KoPTxKpeCvlmI4hR1cUkneO/44tEeL0GPlg7S6+4B0NWWn2gltDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xkqu3uDX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OV/ELeh2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D10B606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D10B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xkqu3uDX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OV/ELeh2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aaUJ709110
	for <linux-bluetooth@vger.kernel.org>; Wed, 9 Dec 2026 09:59:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S9Nu+P0H6IbOIFbO+wASej
	PtY2WdA//uzs28ZRDp4RM=; b=Xkqu3uDXvnNG9WrEDrayLqGB9WVpOGYd9AoLaU
	2zK7QG3HVm7TujxBzTI5LMXJyZi7mbok1gmUe+7ApNGZkrucIKvVLLk/AI4v+vEJ
	z1tT5E9TJ0rySsaU8EhStX9t4lnxmN3x3d9UHnkGUge3lE11FUer7cpOfBQF5Gzd
	eFSez2ukDUh5eNb7cJZtsQJrik5fFIOF2KO+4a/7FJ6kpmiz5egIQpvBqBWpnTqx
	Yk2uScRhMz2p5H/rypc8HMYU9JEcdF/mLWCeKs+eCAppC1iKLQgF19+EG5a5GXU+
	VMiJ2WfhxspIPC1cmgKSVruViQqYMuEZFRXnR2TpvDsMf+xg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92rx9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 09:59:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b434b96117so176036a91.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810396; x=1797415196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S9Nu+P0H6IbOIFbO+wASejPtY2WdA//uzs28ZRDp4RM=;
        b=OV/ELeh2c2yWuJUtAZxb+09YF9HxcSTzHQRe90PvxFFq2R/h83g4SsAnKamhTwzWbk
         iR/yrwdeB7kKugqsFO2zoJrDyHh/SukYk/kmY9kZg+Zd9mv7FwJlN22gI/+mpWzH4POV
         ksTZTqtZc5mOfg0YXwSSkjMXS+zATCGXHyDBmsHo7wZLy9BDBcD6lm06c7Yan374EQAQ
         X5/eFrERvjR7lC9CqK28HY4SS29QT9TNi3rFNJrYD/L9LMzP7tQirzD0J4o/4cfs9o6N
         0b2N0/EIvrLGBWHnbhsvYPSTWVdQ/PxpMM6eHHjZhX7nS54AGDNhI5JYzn0rBortcwmD
         LOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810396; x=1797415196;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Nu+P0H6IbOIFbO+wASejPtY2WdA//uzs28ZRDp4RM=;
        b=GJaX8DM/PPHimaYivVUmWiSQ+W3aY5ZrNjQolQV1amQTahgkAmaL0SckAdm0VdE0Ut
         KfhQtcR210Axo0DzeCaeTEm0j85zov9l2d3mqvCteiVA7fBSnVa8gTPTkOd4boXSDCEK
         tdpLMrXXLiRfH+XnX7O+dyrfUeoFjesiW2FxDJsl8A1qYCiCaBCMxc1uhljZiiVLkcCD
         n5zlzUzglvU4FT087oxcLmbWFW/q7TJCON8DSoHhFbLRTUkIzds0OGWM3J9o3Rboh6WG
         OXljQtrbCUjOpLxcRB+iAXqMmO+Xkgb/b4ZHAcdCV2vJZWAUvubT0VRdFpUqCFsfubau
         9kKQ==
X-Forwarded-Encrypted: i=1; AL+hErGX9zz8znR3V3FPAyLCsgVMDBHbCELR/k9lFrQuSyCvYkMLidDjCM5v0P+Cbg+ez+PlU8GBvhG76D+Qsusm2dE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGodCpaH+rweaGE4GyE4bg+BYQrjAf6NBnCh+PBTWuvf3XRwlxx
	jhMkXmQ6h5TiIGqjjw2fb5Tx7EQy+46bTiTGM9/aiQYhpltUFW1kkda4QIW2oQcoaTAOUf7fFCg
	Bs/b34rmJEKOMmAPLhLA/GvjgEpTnVInAWCHSxGShler7cPPH/4lPddBfK5kDkg9lIZ3R1feiBW
	6aMtA=
X-Gm-Gg: AZFdTZdH+DEPjhrjyCQb1LydZs49mz7NnExi5gwehjCXtinKtzk0CMmDDgxNML4uleO
	UWgwqAinxTg+yKrc6OQDoJR6JBSparGryqVm52ifRwhqGsYqyxsPxlLS66W/b8G4bbdLXUcuKKg
	QZLEZvjYoN3JJ/t3NpdB1rmzM+BTAxQjFkZ+uqfj++NFQAQZJBJhNrvDkpRHHZ8jpZxWGax85pp
	SeUOOCNdYoIBPeHzaNDMngogFdNOVpfXastXNvkDWjBnuLMknTPsjm6fiyyOvZVWUV2wXYQDVwt
	GLLLbKh3GWYpF2PIejWtvY02V6gEKd8GLYEvST3fjHfFWPH80husJPWOoKCFBbaW00hhS+CDfLX
	SV/RSP2L6SOUVZIyFgkPz7gqy0iKYAtjetIWfskWU55IG0ZxDbKyeNmpvzGWh+D3CEZBSvpyt
X-Received: by 2002:a17:90b:57cb:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b86fca2b1amr3832747a91.0.1796810395610;
        Wed, 09 Dec 2026 01:59:55 -0800 (PST)
X-Received: by 2002:a17:90b:57cb:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b86fca2b1amr3832724a91.0.1796810395144;
        Wed, 09 Dec 2026 01:59:55 -0800 (PST)
Received: from [10.231.195.100] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm1450372a91.13.2026.12.09.01.59.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:59:54 -0800 (PST)
Message-ID: <d571fe16-cc17-408d-aba0-c3be3bbb6588@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:59:50 +0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>, kiran.k@intel.com
Cc: Marton Toth <marton@martontoth.dev>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        BlueZ <linux-bluetooth@vger.kernel.org>
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: Bluetooth: HFP broken on two Intel btusb controllers
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b19269d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=tPOasLZnW0fWrStHp5UA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX6Ug1++i9DNOx
 Mtvuzb2fPiGzcAWwAZeAtIAVQzk8wpoiL69ourDpF9B/M1Z2XEFmJbqBPq082smAhVOH2nbXEI+
 h1D9IcxPHZr3gPdd5NHTwJOChrPc71kWXxUK9C6WYb8bQ4d3HOazMJMFWxjlG4nFXSBt0FuTnS0
 vo1Nkot8wlERKup/Br7rkXYVZOOsAIFL5DaIZzeEhycCIJAB23jLY5DllgmdmcRQD8BOJiyHizZ
 IWlQ/cDWFh0OM++VBUGcdGacpM2372FcvhQc1lUSKKJs8iQKGK2qgExpi8aMRhCKgv+PDbxUt+W
 mNWlZkaUeTI5a9977LPgudz1A8xRFmx1W42CEaX67i2wQIFOUL/Zm3RAE738U3ZvW0K4+vht5zo
 ZXFbQQ2stTmC6WS/lEAr7Lviod/n6wCSZ2oFm/lAjUyKz15+pM3hznytbsAamQ4KaQjlwS/JseW
 xmiH0Xlln3z8gxrTsDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXx06cltgavSo/
 6kZN7Vq7OgV9oexyM48HsjLRdKXO8nlPT2J9AUfMm+4vL3CuFJ2pZpeUL1/PxA2zvbVBKyWs+uk
 9tBNm99XGDzMG8xxy8DROLWjqX9ecKk=
X-Proofpoint-ORIG-GUID: MRCQnjST1N96XEEvkkD_k0YLQSl8UKOt
X-Proofpoint-GUID: MRCQnjST1N96XEEvkkD_k0YLQSl8UKOt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

Hi Marcel, Luiz, Kiran,

HFP/HSP is reported broken on the two Intel btusb controllers below,
which looks like a controller firmware bug. Could you please help to
take a look and suggest how to fix it?

  8087:0a2b, reported by Thomas
  8087:0aa7 (Wireless-AC 3168), reported by Marton

Related discussion links:

  https://lore.kernel.org/all/20261125143828.554045091@linuxfoundation.org/
  https://lore.kernel.org/all/axFfOf7RbS51mN8S@x1.ze-it.at/
  https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
  https://lore.kernel.org/all/1796806466.fc93883136dc@martontoth.dev/

History:

  - HCI_Enhanced_Setup_Synchronous_Connection was introduced in Core
    spec v4.1, which states below, and it remains unchanged up to the
    latest spec v7.0:

      "The Host shall set the Input_Transport_Unit_Size and
       Output_Transport_Unit_Size to be equal. For HCI Host transport
       the Host shall set them to 0."

  - v5.16: commit b2af264ad3af ("Bluetooth: Add support for
    HCI_Enhanced_Setup_Synchronous_Connection command") set
    [Input|Output]_Transport_Unit_Size to 1 for transparent and 16 for
    CVSD, for HCI data path. mSBC was added later with 1.

  - v7.4-rc: commit 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO
    Transport_Unit_Size for HCI data path") set them to 0 for HCI data
    path as the spec requires.

  - Now the two controllers reject
    HCI_Enhanced_Setup_Synchronous_Connection with Invalid HCI Command
    Parameters (0x12).
