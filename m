Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646334;
	b=GgL0SeB2D83a+Na8zV6C3m/8AQ3GtYEEOE+jUw1F+dOpCA/hDp3DjU/YZIoFmhZB9YoY
	 fzOd+NXcS2IS9hhpKr9E1CL186TlkF96rba+di7ayRUFefweV5O3aznRaQvGzTDyPZT9M
	 zq8eJgtSFO0SHH8Or7RmAUdri0JkoK64umcthctShYunRFVKUWgjwGuTLPek0lj/Aev5b
	 mY8UUgtHvshJAKJDOLFFMZNkdUgXCygW1CibOglgsoWufEx37jY5ixAd5Es8sYySedM0+
	 EKy9JD2DQoQAjHPr7FtNckRRsJnWqLkQOPrrDQS2Y/REMMdC8pZuq+huqeSpVP8F2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XMaRNk1Og8HmdwkpCsnRqWOt46ct9jG65B1idGFGyAo=;
	b=YDLjzwfPNWivMQSO8T6CE2ON5G+xQ/J/kemv/0vOA+SQW1lvXmNYZfwyFf7UY8VFfhPY
	 YQ+UJ8NaB2UxySQ/rnYDLlU5HjTAnEb8FR+0rAVa2pBOKTjaElGHaX9uGMnT6GXy+7/cz
	 FFYiRuYmgAhUBucdPM6gzdOYwHpTK1S4fThllryFGXAUHQpPIb5VK3ab0IOKCxrueWK6j
	 mGRYTdGWXmeH2ACG/xxXqOZpyc9DrbkLSWo4lYsRGUlyO46jJYjiz41JSmzS7XMjxeiTe
	 Qq8gnkfM/MDRKIEIc7eDvsrx6V8Nm0M5oTfQ4PxiMeVIeG8IXq5irN7/LrZ/z85SOBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgw9FOw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR8ox303;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE6606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 12:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgw9FOw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR8ox303
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7oHI3530075
	for <linux-bluetooth@vger.kernel.org>; Mon, 7 Dec 2026 12:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XMaRNk1Og8HmdwkpCsnRqWOt46ct9jG65B1idGFGyAo=; b=OWgw9FOw8SFaCrqi
	fO8C0J4v1HUrVeUlrXjDL1VHcx1zLocSbmU4FhTxalqzY5WqVSm/Y4ZRMxxCcLCj
	r7kOVbY5t1+bqipi00W80yVeiXx5iv2t04Eg6UVekCcs6q1baIU0QUhZtEEG9Peq
	SdygfMshUFYuRuhT5BthWrt2/Tc3UXYY1tWKDShAuIUuxT3exJsmvDWXuG44/wRN
	jLCgt8VLORaU7jb5TGOoc8PW8bSv/Si3s0fbBWfixgzvx6XeC/S4ZXTmPQjw6QAL
	30iRE42q6/XhwboNfh9MNIBRi9SN8tSSvCSB/aYLiYrKeD2VygEnWTVFX1j/sMZJ
	+uxS1A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0910-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:25:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02547a462so5233625ad.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 04:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646332; x=1797251132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMaRNk1Og8HmdwkpCsnRqWOt46ct9jG65B1idGFGyAo=;
        b=eR8ox303jXtBmtXhX777Qcn/yEQIcEGOEBAFlal508WYJUOK6hb6soF7lGm3zF81dd
         yEOFtKYBNvjNqKujTEqFR4kDf009viAtgj3tIomPHL2dzzJpXpXPE8fqPohqlYJLVh/3
         eTrwvmj5KFylQnHa8eLl2JIdVUGL5JIYBOGMd5IxN0ENA5+L1kucR1EUM0S3PndrCBaF
         zKii1ZB4V1W+6tJ47XhP2OlIDnP0ad0jzNFQpTGHOV7uyecDU+Nor6rZAVZbv1tpbd7D
         JJ9BVKt4poclAKOhK9Pte6gWVolLD1L57cnFqoB3WhtZ/IthxPM0yyNZay4HdywHIzFg
         1icQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646332; x=1797251132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XMaRNk1Og8HmdwkpCsnRqWOt46ct9jG65B1idGFGyAo=;
        b=zpHaEMEOvHLj3tqbUFMaLUHnz2ASgGLvM/2eFDnEKfOyLi7uANt7wxwkLO6M+TSq3w
         XjVNFa/3BC0UrHlnbspYZmp3ko5I0vioLBFYcTkYhUwG+5XP0l4wvWAcRlrm3CH61hoW
         pEW0Z7abkyM3GLF8kKogLrUomkqtFUnnI8OaFcwz6wR3eVJYUIQ08D4iMinLFWklJnuv
         3e6UmRaWJnB8nkN56HqQpVomqzBY+daCC9CVLALADb+w61UnTiPxxp5eU/+fARwnRrHm
         QxJRMXw8a2TVQKm+cBbUJrZV7DKzkhd68Qfbd3KRgDX+8CUlBqImK5rnCTLETq7n9oSi
         I+Og==
X-Forwarded-Encrypted: i=1; AL+hErGhN9zMyoJjVqz3ZpfvQn7H6iXkfRysDetwk7ttfRs6iyiM36m+s9lwls2eGO7I/dxrL31vg2O2OUxnwnPVfiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fhGlbCw2FU1e3+mjrHV8s7LF5S11vbWUaerHY+3RX6JS7OyvZ
	jHNeW3S1Poni0t2iA89eLQbY2HBLZU9ct5Z41JWwew328EEOdlu1efpbD3YdbdSKla81ylK7Qhv
	D0OK9xVfaVq0/BxOpJ1vrnb6rvOwAcuZWzJRwSR+vuFannrPn4TDsfKcgvVs5mU/V+7tNxXs=
X-Gm-Gg: AZFdTZeI/uXRNikMuydwDT6BIxR/mHx8CDCYrR8hd9h2k8vnVyt+hliF33juWMjOE85
	/vuoC2HnajmargCrZPOUb3a16i1sVzwlRslwrQjyRb7kLR/6lVoANnub1tfSU9pK4FBSa/RxNw0
	mAmmCrSF4/imgGUNf9T1/Zs77Fb3n3hAalmZ2QIQc9iIu9YSslYCmCv1AIU/CaujZEwmtU3bcpA
	1oc59HjLy1Gi1INVXKBBtI9f1lTC90VjY26CUc41gBHDOjMN+L74hoQbi3PWlvnUVPOoMKRtDaw
	jyAfX+4IiPKGp08xqlOUHa4B52GAPSS/DukjXQjfDsOGSj8AtuqoieIU48CKEPikm0oVza6yUIJ
	kfgEQQo6Dzd+GnGDdijsi9EsGlRvJE+OJ3ErXz3YbAL2BvCQFr0M4Tnvc6ZkAQy+EFAY4ud2jK7
	4TNVPDomDl12CwZ/An1QBbjwHcmle6tOWcYKGgcw==
X-Received: by 2002:a05:6a20:9482:b0:3f8:fc10:f77b with SMTP id adf61e73a8af0-416832695a9mr9372086637.0.1796646331832;
        Mon, 07 Dec 2026 04:25:31 -0800 (PST)
X-Received: by 2002:a05:6a20:9482:b0:3f8:fc10:f77b with SMTP id adf61e73a8af0-416832695a9mr9372061637.0.1796646331309;
        Mon, 07 Dec 2026 04:25:31 -0800 (PST)
Received: from [10.249.19.246] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm4972806a12.7.2026.12.07.04.25.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:25:30 -0800 (PST)
Message-ID: <e6f80965-d305-4972-bdf7-3f00d146aff0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 20:25:27 +0800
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
Subject: Re: [REPORT] btusb: QCA9377 13d3:3503 on ROM firmware: HCI hang
 during mSBC SCO
To: Iaroslav Voitovych <yaroslav.voytovych@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tibor Harcsa <silurust@gmail.com>,
        BlueZ <linux-bluetooth@vger.kernel.org>
References: <20261029013350.360574-1-yaroslav.voytovych@gmail.com>
 <bf27c4e0-31ac-4ee6-b7ba-afc6744e5c0a@oss.qualcomm.com>
 <20261124043440.1206949-1-yaroslav.voytovych@gmail.com>
 <b5219ca5-a8bb-4dd3-a4b1-692ab362d400@oss.qualcomm.com>
 <20261127193124.2627445-1-yaroslav.voytovych@gmail.com>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <20261127193124.2627445-1-yaroslav.voytovych@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Aj9A-LZa3BCTmrEB8HNEDdg38s7Mio-4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX9d7cLw5MEWLf
 osL2g0AuV4ZkOxCwaIlCQQoFVBiB7ZAEWImPZcLgYzODBU8fgPppxTFXSxulgD614rV1CrsE+8O
 zCwri6WyLM27K1QuKGM7s1BwhE1Ilfo=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a5bc cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=yw3G0YJuaMDzBawD5fQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfXxx8M8Rg5cqK2
 n2U7KwPmuR2OxvPG5YHlSpNVZGknvmSAAwdnBuUUPU4ZZQRx6EC3nFupfErgyJCYPYm5JVWoqIW
 59PUO0PLNcr4rnt+psKb9oM/TYNwz/OU9Ai3THFCPmTGfQHCebkJ8fCQ65g55Cyl6jjKnubL7P9
 +V0sFVGe4US0pUXT1mKxTwyLaTsJnYGk+PVSbUzXpjkzrYln+Zq/Uozg8xbnc8GQyQtIlOpFN0D
 xaBnfYA8V2M0QCgy7mK+5nJFJx+cSwKObCEh3lXR5BJHx5cdMGAXCNiwR7qO0vZoF3jjPmhaEas
 jmZxjdUStKSO4PNK1VOCfhMO2zGrgwIl4uOXIrcVUd+D/ztuwneiRKvfYauHpclLFEqHHNo8bFH
 7lu+0B3RQLnvNYXVZf0R7Tq0gjClo1EKiIb5TlxtPHOnMTVEgKNJAKSmbb2m3omAZQuJqRXyvoX
 2NZi6MXasSSWtix4upA==
X-Proofpoint-ORIG-GUID: Aj9A-LZa3BCTmrEB8HNEDdg38s7Mio-4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039

On 11/28/2026 3:29 AM, Iaroslav Voitovych wrote:
> Thank you. The Rome 3.2 rampatch and NVM are not the intended files
> for this chip.
> 
> When the QCA9377 firmware is available for testing, I can test it on
> this module (13d3:3503, ROM 0x302 build 0x111) with the test that
> showed the hang: mSBC calls with headsets, counting HCI command
> timeouts after each SCO link comes up.

https://github.com/zijuhu/qca_btfw/commit/70b73075914a433208b0786f461cfe745cd98831

you may try with above QCA9377 BTUSB firmware

thank you.

