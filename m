Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209897;
	b=gnD/6VfRQR01SdBm47lQ4c1OLSIVNB7gIRR5T5YRu/Y3vcmBd5Sj8NE+EihlO3ZQFs8Z
	 kEPrZqA5H6QI035b3RD2LJOo+AH/X6Ut7pORQtHYjqyKXEYiX214Rf2pFflPse5PS1NRU
	 JB7aBTAwROqPerHXI61OIfGqbKMy5TPN+KFBr15VmrbgVD0f5jvOw9TvksiAJJRkSvqbD
	 evESiQfqBX4oylc4fmPM55Tkv427dElw8JlgSnXrHfV98aG75n41F/3pgh8zbfsWpGkxe
	 lvnkBQBjt6Sc68HEwPHGBdgPsVNJrR4njW+I1ItDVH+rXmHVH1yTNBjIzll01sbJo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
	b=UpXMtjkpK4f8010JtUdj7FrVpDj7helV/T+bU/sjS4mwNni+YjvqG05r45JSSzQXbUTx
	 TkH/66MSNYp49DDyEX1qqK8UP0sEmirLU1cL3wQNX4v7uGjA4Fu76VSbnscoIohPQ819g
	 W/SdHXqicoVlpVhj6fXIQ3/AivA4mduedgqnYfZf+I1jhFuBLK3BSZ/LVoc7p7eymKYN5
	 Ad55eZq/VLsB/M2hM/C+aZKO8duW3QJcbwxUQmfzHXvDaovlW60w2b/Z5QIfsl7SZC1cT
	 toq9pyVwM+xJiY0W7Heu4PLEPkRe9UMYNvmTPgQqP7TkJURElOXKdsk0gG3bJ4zF5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7FA606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 11:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dSB848593
	for <linux-bluetooth@vger.kernel.org>; Wed, 2 Dec 2026 11:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=; b=HRjBktWsvpsfG0YC
	uOVeDIhAcH8gTP4S+2Ia01k2S39/MjMX6Jhlki3n/jumE7VyFePx6/7U3wWCisGN
	74pR1foroUwdOeHX+NrM6LPFsswzFObXPDKodpx4uN0L/Q0Uj9UqZT0kojE/KpNW
	8wF6N6taOQvZw/X0qV9oZXbhIOEEBeMggcUuWtd1jj4v+tGDin+yqhn8M6Z0Qqgb
	bV7wZ3czO0S+roAr6qEiLYru7y6nMV7DFWwKoxFXD8qVoqKOz185ygLE+E96sb4c
	9OUoKaV7ql8nIttgbhonvmruj2H9601SbI3OlYHrrPED8b5eoeGk7Rosm5kOkqeA
	V5ZZeQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4301ct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 11:11:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so37691441cf.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 03:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209894; x=1796814694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=e26lHr36Rr2rG63VhNUjXc1Zd7ChBNx0F2KYoQ7sIclPUX6Kv94II8OgP0mEoYWODo
         7+ormYnIXp4XYLSpfaMmYNIMpnsWEC49YSfuh+L35e4XTZpXlpcfuZkplJ/9qGcovKUI
         f4q4422ZgfyfpOj5Bf5ZWIbn2nItTQaCZt93W9SRc/A8usicZqxV9vB/kCD9jWke1DLl
         uo8aao1J4YgboMGGaahWD1mvMwRA/fiM3w9krmv/QNS9shhE/OsXwO+AbmeUZY/TeWbZ
         elTXKkfSHKlzGOrTFjbVH70X6NZi4nHmfwRdKUCrQ5ef590c9s7XdIF9j2PNFaixK6iu
         RpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209894; x=1796814694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=kqjIRn8Kx/Mly1fGp/xFy65t40xk/Csqi1Bn3usGi/ujXILAbc3ZKBYy4fFJrnviN6
         Km9LuQMM/RDwyc8bRuxVFci3K98GohW5A+09PnDfqyxVV5IXqrFxlSzbv75wkkB8V+C/
         vrfgNdz7u3Vc3TdAfe2/evYCCdSQtH9gI0B7GjCtEXnWIqRc1AM+ZbfX3aMcyDmw4zGY
         BfciNcFvN0yrOgqTD5nn2U9rD38rz6ACDRmFvvNzfyBwQ4t44vxKeOM/GXpwpccyBIoT
         5neTN6FEj42ck+sNmt9F8g9eXhFw/RFFfZyOKud4qXuuL5rv+XPQ0fqYS1p2luAG7V7+
         YLBw==
X-Forwarded-Encrypted: i=1; AL+hErHHGEf11Hg3MzY583k16VGF5POotyvO/KEJqmLMgL27MrycwBWC0O+lR9FgyRzTEQzcOksiArtrYKA2miUMUPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hM7nmLC5BBN2Z6eZZZdjeN4Ffs6QtPRj6TDd1AhODuzxn3ZBY
	U1cCphPbW/SfjddQ1QyrL3FmznQUZSsvYulZeum+cUQKbghQtrVOtzUvRMVrXk0urVxwJqAUPIu
	LLsYHthuPB8K/dJOxKzlY4p8ka0bSN7ktFMpZAa7q8M/hpwSF/E8QYk7NcV2gTviEqHU9W9Q=
X-Gm-Gg: AZFdTZemu9l7eSXhzGDf9OJFHGF3/QkbiDLPalvOKPWpleBiGaTbCswM7eID5oiy0US
	pDcPDTi4pS5HXMEWZToQHiED/KMaVc9+KyfHbWsFdEzpYCj7n6wbIF2Q6Yo1e+OoNGuLapnYq3L
	jeEmPFFJikMACP6PTW6AxxEwNRhwXatp6FazZUPZkVp3I0/P3H4urPmcAeMn6y6e27uumj5nWLQ
	ABKugA5Rl7AJOcvA9nB7a99103o2FIkocTc+ZylC9vHPXCVOzDdDYmOZAyu68JLH8bj91iEkffe
	IgjODsUATdgk/LhYG0YZbOSJdh66n8hjMrbM0RTFDMzmc6GhI60JTj5Dj+/rR6v5UYHv9ILMsen
	x/obhnyVhX4TDaMony5c/gnAoPk7iDX+L9VDrPiqjL3kpFGvAO8y2jgIZX+Puv1Kh8KNFQQ==
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466333121cf.1.1796209894221;
        Wed, 02 Dec 2026 03:11:34 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466332311cf.1.1796209893526;
        Wed, 02 Dec 2026 03:11:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1353930366b.86.2026.12.02.03.11.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:11:32 -0800 (PST)
Message-ID: <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:11:30 +0100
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
Subject: Re: [PATCH v1] Bluetooth: hci_qca: Wait for baudrate change event on
 WCN6750/6855/7850/QCC2072
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann
 <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
References: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX3vzgC1UdEmCK
 wSZyNe0WJgueMd9ddimJ7G4Uhq+O0212djtpGUU+1Btw6L6u95oOPYtIy0BPbDOLngyQdNstgg0
 z/6LLT2Woh4NzL/cZ0iwJLgFOfmOYvTMv7V1IBZ9hoF7hp4cUC/7e0XsvWc8rAO58dnOEXfc2KC
 3Wk32F4hWSuiuYFYR/vg19quhSpJZMFpjosAyvSRhlosF51YXoL8arUTYRSNBsTzhMR2+2haUiC
 Q0TJnHRcejDe0EMK/fOziNgGskcAITTgU8ri8kk7UDngLEzxhNDcP/XO/gC31VCBPvi6quWELCB
 XwKce0fQYZ6dP3HsL2DSMF6/9WIecoSrzZb20jJgtYqjkyerB3rRn/NTNBji4Z2WcVTqK0t5Dk6
 HAkLmQPCexp/Rz29wteJYwMHBNMmg+Ysu8C4xGSHTKudCV7SgZAkHv2BERg/oedbRHiBqwk4XL4
 GWlYZ1s6x6BARl8VdxQ==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffce7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kCpr30iF9jLdavwIBpMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX7L/jXj1ekfxF
 e2VRwFvxR0YdoNeukYhoyaXNIpMhFaJyuRE3V9q9iiPsy/09O/WH+nV0iVGj8zPsZSYxY1QUMIo
 ZkWVo/cXRISxK+Nhp7vLATXudSMuPac=
X-Proofpoint-GUID: zBFT_vt0761c5VcZjffHRR0u61pLvz10
X-Proofpoint-ORIG-GUID: zBFT_vt0761c5VcZjffHRR0u61pLvz10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

On 12/2/26 12:09 PM, Shuai Zhang wrote:
> The baudrate change command (0xfc48) is written straight to the UART, so
> the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
> answer it with a Command Complete event. The event arrives while the
> first firmware download command is pending and ends up as:
> 
>   Bluetooth: hci0: unexpected event for opcode 0xfc48
> 
> Handle these SoCs like WCN3988/WCN3990: drop the event in
> qca_recv_event() and wait for it in qca_set_speed().
> 
> Getting the event also confirms that the controller really switched to
> the new baudrate. Without the wait, a mismatch between host and
> controller only shows up later as a firmware download timeout.
> 
> Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
> Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

The tags are suspicious - is Cheng the owner? Or is a
co-developed-by missing?

Konrad

