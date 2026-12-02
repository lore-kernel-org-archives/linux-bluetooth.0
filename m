Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216004;
	b=IA5EGqNcOHX/4Q3ttkT3GxIwwbsMPXaohpQveLOnZiWhzK8YtHhPkatWppHg+lAAjJYh
	 vG/O79Mhk7HPqWHD3NudtzYEgNWoCJtdyuGEzFOSukpDh5ZigK0KPXdPN0ReTO9RLIuzp
	 aBXKGS7LOaDDRMxHqWb1ZOviOFNjAb6CKVo2Kab1X5RLQUViejNOnVmLEHUwNbmpwKB73
	 nkPyVDW3jZSpIDdMQMeGv2NKu5Y07NgM0EA2ANTX3rSQPNtJYVivGJAjo0P+mw45A/Vkc
	 zXULXJqcJYty4C13AmzpnWxn808LM2ZduahdJXYYIheJ2lmZidxtuZciRW3VW1vMA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
	b=yy29/lFCUN106dFwTm/Rk9Cve50QtapErJa0LNUP/bbobaE6d/tZytHAbu9N3W88/y/6
	 tbgJbFLfPquyzlmRhcUtWeWgspsD+N0EevzZ3ooFQooNvsXMrtpTK9v1+XvjDpTpc2bW4
	 hYZTvEBJyQjGCsJ3OemfauLDooTUu2BvlO7rRc1rsSiI6YKcFS9n7ntTr9JMdQD/Icdjh
	 9soBCGZ98cGShFzFmnQ+DT9In5FXHskLJhMtvwMLr/pIqF96Uecv5DL6ym9jPjZXPutu+
	 FjrlmECAkEuOMU67ngT9EKv8hL5h1Vk7n2YjcgC9ZEmVITug5iazB36itGZP8hf1oHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QJM106DP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hvw7K31m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C43F606A323
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 12:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C43F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QJM106DP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hvw7K31m
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5HBa4159813
	for <linux-bluetooth@vger.kernel.org>; Wed, 2 Dec 2026 12:53:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=; b=QJM106DPKV0DQPwx
	ibcIhfQ3okcE6W/kUqRUdXpLZIb247cz2Ivu952o4zu5ouE8SOp+CbTYk4Zags/v
	fc46QX0qjySbh2SPOoBHDb6MgxGM6qRidd/vFBdmFr2nvxWM4M6evYfypcXNUrwp
	S772ky08IAwc4iDio5d/r3yokW9GcMDVhR00pSotqhcn+08WF1XKROMHoIJz7gw8
	R1PY8/CdwY7nuD4BERbE5CNFn30aIVGQJtabgMzwboocFZi3YzF2kBUS3IQlzFj2
	hRfhYo7anxdL/X56GadM+rZdR/+208jTEPlxxpjknzBQgI+9bpsRd/g4pqMUWraP
	//I+lA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0c4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 12:53:23 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde9044a96aso9135065a12.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 04:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216002; x=1796820802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
        b=Hvw7K31mPW+gVimxEFaanpEI6z3MeBVuoKZH9fbdYtDeF+Tri6IpGHGHwvy/iukFui
         CnbYQYK8zeflDhcp7g54e79YxL4Z2naM+u1K4udyyRjvyCHo6kpcR6uZZEpgehAU6oeO
         AFGFkMiuXEu3IcSdpL8EWc+rjgfQfXR7dSqJg2pOD1/v20A9RXJy9sHMGBaJYqSZ8cKr
         iMcieYwpFgOeBsyqTHF9aQ5P6xOn2O9nIX4GTayisQU8wEZHTrxtZCBji0vMl1OueRiE
         ZifoAZyY6uDInN7BX8xJuMHv0Lgz350D6DMvui/AyR8j5eL+ljPHf+gJQeDWouMyarQy
         F5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216002; x=1796820802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
        b=dZakbd0qZoZJPatLMpZbL3QcbESasWVHnC3El0/jjDVdSzA9vDDVzqvDH90JdFYamz
         7s/SuBmXxOZw0xh8M8+mNpMZj1W3gcfY7EM5fLHMakCoVRVHPeMiaIutPS6xqHijxsAN
         EB+WhGY66IaJFZzpGvqaR4DRktG+60cG0dhBIzyRh542PuERRRe+aq9+AzPeTroipMUv
         R8rJZnHyudgMfCJn9YDOWgsAUrsxSBI2aEti7zW5Pp6V5KvSg2CfDWlA9+LTnzBC7q4G
         3IYgGpJKwnTkkcSbZZIrHoLITLHeQPELvmV2EBQlbqjtilgKTiyD+M436pTcznTimX0M
         APlQ==
X-Forwarded-Encrypted: i=1; AL+hErGw9inANkW4WGBzhA7U+ANvGTfg84p5D67bH5xZSBPhRKDZSjBtkfRbU/GWDV5oG6kU6DhS/AwTXKG2gG5c1qQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9F4uRyzj7qgCaxe80gxBcnVySJJoayQhhxUsAT4CpClcHgOxC
	Xur/5NktK032nRG1cNcXIBl5IjvObY9LXfch2cNqsYwUhNqlPt3viY1/24x1qQ59NzeFpOhfBRt
	5hdaERLO2mBI+uDIvwmtQmc4y0r1LP7GugL3pbdti7piySg6FUQgU0pnnHmsdIyKOlt6Jk/g=
X-Gm-Gg: AZFdTZfopQTt072pjcWMnZv+USA+F1ODrQ31AtP8bfPlftbhxvIySoBZF2AFnDs+LDJ
	M1gn4N0L2y3qIYsbCwOErk29ZS5tQl2T0+YBIFKbemDZ2QiT9LLUIuT4MXAT7xB2+U3dV53bopY
	ANcNL0JmJFmHRZiWkI7KKF9n48BnDwFVt8cOxa8IDjybJUyLBoy1ApHkQZ1nmLvpOoAJadUyqzm
	6QJSIwTkC9NPIsDznPdjuqKCnGnrTqsOFaezX7UMkDOuD3gXHyF5PGJR4fylOKRhFJ43SUbthUk
	iP6RfYCxJ83HTu1nSQCElBeNKjTHHJ2MTu+7WTWyDLqUF5CgHKmrKnAEOLDhMMZ/Ot7VGHTqdEg
	qFbDOemj8oie8IWfpeOjdipCg+rp6ZeM1rpQqDB7IlwMClh+t1q2fYuDT6d/c0u4/WTo2ob9u/M
	g=
X-Received: by 2002:a17:902:f708:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f03f1ec76fmr406963995ad.25.1796216002589;
        Wed, 02 Dec 2026 04:53:22 -0800 (PST)
X-Received: by 2002:a17:902:f708:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f03f1ec76fmr406963745ad.25.1796216002117;
        Wed, 02 Dec 2026 04:53:22 -0800 (PST)
Received: from [10.239.97.158] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dbe86sm201569465ad.32.2026.12.02.04.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:53:21 -0800 (PST)
Message-ID: <4693c25b-15ec-4f1e-91ae-d462e78151fd@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:53:14 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Content-Language: en-US
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
In-Reply-To: <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: FUIZW5wpZBCYKHCMEtSkVKWvXKwjtSDc
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1014c3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=A-N0-C0XlEn8mUo205MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX1PMISrX9RDLG
 h0CfDhOZqycEfJURQbvu3l9V9o8GsKyUAOlDIJxcoLqLC/qIXNlVIIDVZuan3Epj1R0RWG3OHl1
 D5fMBjliW0rvinnthKMSSgy6M9MBouZzoPyuZCozf15AJLqEDmchplBOFQbOiz0J9NN2DjmtyMP
 mcnxnAoo1Lz56NCVs2DD/KxwCfg0LPFDmk/GD08eanMHEyph9MpQhNIPj1lfmqJ+5jy3uu4d3mB
 ED08tKoL3X7G/D7Fk9r98GsumjZUwVTv7GWiKbOexIoy2cp0OCPieY/MFGKMSGv37Yh0gZOOKT8
 +4C+WXKJ7TV5tHMuRf0EyX7jriCKrMlcApcZC1Odxp/tmzA4yIR4xz1xhmkEfmCXqfq/3VAyETW
 zzWn4LGTTUT9rY9io3p6nkkE/nFGFSw20O0IqLR45uT/D8ChaPE2o8IidjxochKAjQ1NexYGIux
 iHzTLtortc1bjzsUptw==
X-Proofpoint-GUID: FUIZW5wpZBCYKHCMEtSkVKWvXKwjtSDc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX/+3XaRagqbJz
 cL6VRT6V2rruYy4kYxsJjOa5iU8F+RKdhgQKJKpN25E55d1/dDs3vVHCe3CZbLvc8ht8M3SjdwQ
 LEBnueIfcCyYJs50uJQWi/+ICWxmeMM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020051

Hi Konrad

On 12/2/2026 7:11 PM, Konrad Dybcio wrote:
> On 12/2/26 12:09 PM, Shuai Zhang wrote:
>> The baudrate change command (0xfc48) is written straight to the UART, so
>> the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
>> answer it with a Command Complete event. The event arrives while the
>> first firmware download command is pending and ends up as:
>>
>>    Bluetooth: hci0: unexpected event for opcode 0xfc48
>>
>> Handle these SoCs like WCN3988/WCN3990: drop the event in
>> qca_recv_event() and wait for it in qca_set_speed().
>>
>> Getting the event also confirms that the controller really switched to
>> the new baudrate. Without the wait, a mismatch between host and
>> controller only shows up later as a firmware download timeout.
>>
>> Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
>> Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
> The tags are suspicious - is Cheng the owner? Or is a
> co-developed-by missing?
>
> Konrad


I’ll add the Co-developed-by tag for cheng.

Thanks,

Shuai

>
