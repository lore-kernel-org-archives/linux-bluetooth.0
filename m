Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782263;
	b=gM3KXXXW2wVu/uo7NGKD8qV9C9bHQ5puJQGEk4Dlx1cvaTBk0B73u92ggsMEFn7tlVVq
	 8E6R80wrrHXlUBAw77lcLIEz6/e4AYKQmIyrFvlsqWDcCxqFkGGj2SgfcJH1aW70GA/s1
	 LxLvJn+y1+aBEKvaSK8Sk3JNOUOJ6ue7gs6yOda6Yp3A1alAOOcbHu9IdZtAW845k8i5L
	 IUMTM3MTLf07q8IvISYr6pifLbvuCmVOaa5GJ31iPg4nakuUNxzOv+qqYissrVGHtXQ+3
	 tId2M/lcQUc4w2LJhu8zhp8mGkngvG7wsM6TK4f4pq+wg+a2D7IGyVCBv7qtdPEROpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
	b=syzxLzz/G0bRcWHXivsdk+2Su/PiNTzG8/v8T9Jfg/vwLfRJgn5ERMFnWIZFqdRezj8k
	 Gr1LxHEW6FPIEcEsTZAwVym4NH008pv2cfvkogO/k8nYGfLMce4+ic9wM9PUXef3CYhUv
	 zOmiaSrUJQevh4qQlvA5N8TKN6n7qY4W4Fkod6L0mMfLTH+MU8ExvyaT9m3GkLhC9dxqJ
	 AfbrsxShDg3EcTCzJrfSaZWZdEdnS5jbhV1xlCldmdLgTH6SPWh4GUQ+WX5g6YekQLKrb
	 0/ygsJ2ueqMw9jzLNUjARbr/p8mUsU3135ZognO+7wPjXkaWim7w06MyNSViFxI0MTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTluWHmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BB5606A320
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 02:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTluWHmb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xKYk1092285
	for <linux-bluetooth@vger.kernel.org>; Wed, 9 Dec 2026 02:11:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=; b=Nyz3Z6zEsWw/4tqU
	wXsYd+dSTxNgoCar9VCGKcIIYz/UHnxKdBAg9xeqvAA3GZCzW7gl3Vycs6oOiP8q
	S3eneS+c9jXARYHDcbPgTO0uJlPgMlO80T6sdgYp0F02rBZvJa2oAztQgnIcoLb8
	kdfghNWJx/B6cCmi1qcDMDicxPQt45GIyidRxwn9lUn4jXrnLsNbw/Y8jhqWVvpd
	SFqGvM6+jo12rCqeGkYhBbl5E+qOSoFpdkcjFltHkM8dUk3udcYryskjCeOuv3LZ
	Rw9oJ3+V/iuaGt1wjMaCfxzjWRQUbupBxYAQ0e5I5w03QBcP8RtjYtbahN0g92st
	xT8HVQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcg1sf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 02:11:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02547a462so899135ad.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782260; x=1797387060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=QTluWHmbcDxpefdfujIvxwLxDAvsKm/AsZ/qo7YhFN3Bkxh5eRDhNfj3STrl6BDiKY
         LhEwxd8k9rtaowc77UgA0UTVMSlaOtT0gvKarLG7V2mCg24qFwFvTyPMfSfWEQ6NqrUT
         H3mH+fJRA1ghwtCsauwv7/XFxL4nQuu/BEI4xF17CIhYZNgDdC0+LRf2IGgGVRiavSHx
         aUoPEXNpMwiPkZLGreTC/0R680gtbivkBz9aVRSMsozHnErPcEZG917RXpc6sDSzmm3K
         9LLxffw+PwHy66g3pxUOaaAk4dy2OGPJEcN5otuOJF3l8G/MQzSAn/PLwwkgjCouL8RE
         pCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782260; x=1797387060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=JpokpBTFNYAaBzizE/L+gRwNlcIkR55/CrBg58NLfIvwcRmQ+4SljtPWjLmBqYs0Y7
         +2rd82/bBKpO5wd8pRgk2zNBxrnXy5o9Kx5To1dBVSJ1068imP+JiWFWFikfTuh4BxzL
         sx989cRiUNyoGVSeL5Cd2bab1alUK1JT2Q5pITx21ttxksPVIxw0jY+8ekkGxoRCyWV9
         creJL+7KRGqCoNO6HqFYE5FXqWPLHx5/epyIr3Nvt9QPRSXx/P3+YR0ZBjruyPOV9jsq
         xTF4QfS6GzO90Kx+d8DdGYDMeNLgcBn6lbfD5CnQoS+WN7PyrFVGQW6dXW+ma4LDGDn9
         EV5Q==
X-Forwarded-Encrypted: i=1; AL+hErHCFC+hxY/VehvRVtFjtpPtE+42QxbUxXVIddPkj9mju4AlXs6DPgebASiVDWwBuV7HyPxy+6wHfgmPNpSWPLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuo/VHmx0151jtvTchhgEavnath/D7Gd7OItUTfoCEzjGbysmk
	O/qTzZ+G1Yd+l1vOa49ovRxf+4Bxp3GZ9+LAejTO+0nGTOhjs6SUpf1mUEDmZXAZZG27RCtCKuR
	VIwCQ6CrZUDGO648WD1K2A4s39eOpmd0x/S7DhvMm7rDhRNi/aLveaxAIn3fs6lnbWvcPLnU=
X-Gm-Gg: AZFdTZcY8fSNzgne2ZRdnILTFX2+2I2lBAtBNH5UgrI+dz5wJFAcFgUAMtyEn5OC1jH
	G5bkI60t/EL3LVmc39Yt/DiGKOs4Ws8QF8TBB0asQ2JxZAgpfPLG6CTzlr82NUoFKb63C7mZqWQ
	3+kBd3aabmiEwoQXjNCUEC+9TPAzDe2JDe5Nv8v7Hq9KWBnK3iyyS7KN42VtojgQsnYVzJcCJcr
	Nt9qvHRbASoOC34NmMDecRypmj+Vrj1tprGgzCSCUhGAHAiPW7iQ//DCRKv+MGMQIbzKC6xx8TB
	PeV7KWrLWQvf7ysveg5VZ/GkG/ASqc29tkB1Nwt+ex93sXp9chbqscrN73wj4rZUU5CX0lZ5orZ
	Qx5+x5i3YojvfcEyYYEMdjP5Huagw8qU9evnjWFQ70BPIq1/T0cSgqJj6B+vqVFZO1bnIBd2B9T
	W6vzPLeVmtpVqtMecLVTNH7ccuwix9dUyw8t39pg==
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875695ad.1.1796782260200;
        Tue, 08 Dec 2026 18:11:00 -0800 (PST)
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875365ad.1.1796782259697;
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cecsm5002495ad.37.2026.12.08.18.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Message-ID: <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:55 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Marton Toth <marton@martontoth.dev>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Greg KH <gregkh@linuxfoundation.org>, luiz.von.dentz@intel.com,
        sashal@kernel.org, stable@vger.kernel.org, patches@lists.linux.dev,
        linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <1796755965.e9e408db17dc@martontoth.dev>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: cYFiv4Ri239T4gXFZzXAv7vf8i1q7Bxf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX1LoeQMDksxG/
 3wfQsBYkm6J0XUkRdtXVo/5kryVuOlYi0yiTatfjVvZ4UBZoV+vOFU1rUO1svIHUe8id1jX86Hp
 BPmHwzyTDyYJt/thNEo8BqbcqCo55PY=
X-Proofpoint-GUID: cYFiv4Ri239T4gXFZzXAv7vf8i1q7Bxf
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18b8b5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_k7rTUOjGS7FmVsflXsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX6S+8atzblrOy
 NJLJOE7u/9a/Xh4s+FN0RsLdSpyM2bM1T4fei39h4FK66LKl51rb8CX7UUu1sXsyyiYwIEy8pfZ
 dDlIGUwU/twLKLo+Q1KLub5ed6rfQTYn7sV1U0N5BR9JsJsPF6qIPkXjud9Bbjbn6LBKJyu2Skx
 rjAE3yPwhZe+UhpRfERwO59En+HEMIFSZ/Ofj00Dicym76U7DzWHnXARxdkkHFkz+/fOHNNmXZp
 Q4kn/nnhMtkEsH3eppbqlmcOLN6jKl0n6XPdnM/3vGB6r9XqlYhBOVswu+cMpGk/s2CEL/AkvrJ
 R7vVZXhIe+bCtXoLFctTIK5BFglpRQwlJ6BSY5DuNEihV2Iq8GQpqXo33mscntKu25eh5bPhT9f
 h2czQUy53S/+36CaNBmaDxXcUZjqe7ClpnIZFX6n4sPkvcInVHE7An4U8GdTgWy8apjup5VO+bF
 IWugsxPYKk7ZZXzvHIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

On 12/9/2026 2:52 AM, Marton Toth wrote:
> < HCI Command: Enhanced Setup Syn.. (0x01|0x003d) plen 59  #382 [hci0] 1.728987
>         Handle: 256
>         Transmit bandwidth: 8000
>         Receive bandwidth: 8000
>         Transmit Coding Format:
>           Codec: Transparent (0x03)
>         Receive Coding Format:
>           Codec: Transparent (0x03)
>         Transmit Codec Frame Size: 60
>         Receive Codec Frame Size: 60
>         Input Coding Format:
>           Codec: Transparent (0x03)
>         Output Coding Format:
>           Codec: Transparent (0x03)
>         Input Coded Data Size: 16
>         Output Coded Data Size: 16
>         Input PCM Data Format: 2's complement
>         Output PCM Data Format: 2's complement
>         Input PCM Sample Payload MSB Position: 0
>         Output PCM Sample Payload MSB Position: 0
>         Input Data Path: HCI
>         Output Data Path: HCI
>         Input Transport Unit Size: 0
>         Output Transport Unit Size: 0
>         Max latency: 13
>         Packet type: 0x0380
>           3-EV3 may not be used
>           2-EV5 may not be used
>           3-EV5 may not be used
>         Retransmission effort: Optimize for link quality (0x02)
>> HCI Event: Command Status (0x0f) plen 4                  #383 [hci0] 1.729700
>       Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #382 (0.713 msec)
>         Status: Invalid HCI Command Parameters (0x12)
> 

This looks like a controller firmware bug

> The retry (#386) is rejected the same way. Transport_Unit_Size is the
> only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
> there regardless of what the spec says. A spec-compliant default still
> needs a fallback for these controllers, e.g. a quirk or retrying with
> the previous values on 0x12. Otherwise this should be reverted, since
> it breaks HFP on existing hardware in stable and LTS kernels.
> 

I don’t think we should revert the change since it follows the spec. Bluetooth v4.1
introduced this command and states: “For HCI host transport the Host shall set them to 0.”

We already have HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN, which falls back to
HCI_Setup_Synchronous_Connection. may try it.

> I can send the full btmon capture and test patches on this hardware.

Please Also add links to these discussions for context.

