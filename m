Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435711;
	b=Lo6JYQyAKQ8MBfbMnqbPjrGPRVnume3NiabqEvgqSvKV3aLw4WoJs7O+lyZ5XU/k14CA
	 pzSYnB34H8/JGtRxcnAFP+PzdeN6UPbMBJl2rS/b4zZ5/thZ2s5BmwZZmZYsX/Et9YfVi
	 5qlMAF3V0fcSnrFQzRkoEA4YJgrHYBZcph2KxRRAD8rxbpxalsjwMmx2pIYHWPTnx0had
	 iI8VG1fPfFCfbX9p1uACZBwfxaU8Fb2EacNrohKEEavFMSpa2EVbBVL59YeQFog0gA5iJ
	 27SRHpfZ/MTP5s+hlJ2yssR4akCrjfzJKtNTffclBHU06c8NHcRgIC9Zn3/13HRv9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
	b=WM/xYuS2mulnOy/a07rc5jG1XsA6EuARkJQ1UXg4VPq9R/YfyX0s8jUCWT8WWLphQdqL
	 W2IbaME10QkC7kEiOrh58yTuTUenk8eJsIeQcD+MIaxhLQMWkWUWPCsh8sV+dirJkekEz
	 fs/mwZgO46JElbIlulzdAyL8ZI1H38sVYkyzX0o5MTy2fezhEn8D388eO/Aj2Op9raXQr
	 3RggdszWssyN7KdCi8mnn7k5F4Z6XLwQHWkUwUbsf46aTUdCw7U6HZRPfINZGMCvkjha3
	 29O5Wvf45SeK7tBQW6BIDTjxEW4NBrAw0vpNBLfgQmAdV1EXkTUsgCRlQDhMYZgFSgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kxM/+ElN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxdhV749;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B207A606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B207A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kxM/+ElN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxdhV749
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pO2n3069298
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3p2TZauFndMMlN7qiHFudk
	D46MQzLammJc08KgJWdDo=; b=kxM/+ElN8cfoOGd9rl8TN9/n2XRJaj2S4Sz2ZO
	RsnOqplrFNxAM/SVvPfpsfynEiq8/6Rtvi6vXP3kXjun/fEiFqGKaNuIbztmif/i
	qhkFY0z3xJGQDLtvyyZxHiUqld0Iz47pE1HHIOVULUgvMxTmtvGFS39zFaI/BAFo
	OwC6dj2Hbl5AyfRaszIqS96erxUKt+Y8nCDSArgY6BQJT/eYN3PLqpzD1KRxgZrx
	sjFDKFtsKn0TlhVU/2DiETw800yezKaLlUd7mYl0ixnTRCKHl+OI/M0usTj75HBX
	8/20MQKMn3kLqNEF83orUd8aiqWZkctDuLf7SFEwPFktht4w==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c3ec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:29 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45f00527132so1023427fac.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 21:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798435709; x=1799040509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
        b=MxdhV7497zZQN+bTGxAj8AEiSRuMc75134lQsxf8SPeTqvLVjXqWGzCUCyWmsgnBnJ
         KsPph+QXGSl+jp5yc5xddaJI7qW9toDt1/LN39K4sb+3HoFasTuEN3LoK3mpkd2lhXHF
         yX4ucDpdhkYQCfaBf+pbX+U2RLozuz4FiKG5aCCxUXL0rV1owrjhY/AQB1ULyPE8W7QU
         AeK/eOiz/N7xhy7g5MKb3WOiP3+kMFH8bH8LRFbPR4H1Wfj/zBQGDX+dtdsBi9J66UW0
         wxAxKjED2alDwPsUmO+SceZRq8Zbg1qR8l/1mEpC2knHYhAJECRzM6R2RDZa12CZ4Pmf
         YGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435709; x=1799040509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3p2TZauFndMMlN7qiHFudkD46MQzLammJc08KgJWdDo=;
        b=HRTBpL4n6hGbJ0W7jOJ9V3UBm3dyqxbRnBPNwyal0S4KkvfVsk8woMXJ89HZOHPpTo
         t+2AxyK/6IAF7yrDXKHIVahlxyk1c9ual5o8tQHRgvqNiWfCLhw3nYYlU4UC0QAgd+uY
         Z06G1+86NqFiAGIJNUEc8dCGOelVMqCPor6v6PrDI6j5VuCFwnby+HSkBJY5LCJlEhym
         R21kbjyITNZhYhTLVFJis2UTRHTWr5Ppgy3uYq9sranT2e1S6qcue5vM/AwxyaLkkYne
         XLdIk/s7a2zx7pwok3Sxc+yqqoMTmSaKUWK8lkOeTjHWFlD8B2LDT95I+uw04PabtrMP
         ErhQ==
X-Forwarded-Encrypted: i=1; AL+hErE2OuzrlE/k322yWdBGGrkkQYXBJUAqhyhHOTCZddJgT8lL2RlZxtjj6ClmA5dkLPzE4gDAoAV7fia+dwzCN2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhHIhhNpc4bZtjz+QV4Bpbw9R8rYCG6+cTkgCEM890KrquzerX
	t4QeHPP0J2EPVg0QEPnTzxqcEGjBaBbhI7fq2hIgoRfwJLbiUd7Ko1qVDgNIgRlUpp0ePyDinDo
	Z9z02Ij+NCtOEiBE3zkdvSOQRKHPh2EArzShnyNFXD+LLCQroTGN61lraQP3Idn8j2Y30MOw=
X-Gm-Gg: AZFdTZecn+smNJ7/wBV3SPUM2XsUguuBZMPRi+O3qveWGpJwps1mdDDQ3aXlsxpxRJK
	jom9a4m2mEm0+YEPGpd3Il5FnqH3+a0EezIlnGHMNxC8YqFWbU8QbKHhSIOh002ehqXk0vejT32
	3j0EyeQ3pbz7YYqPhEZZECUi4ClKlDJaDH7HPW0ENT0L+dzO1sKGn69hg7MYz37Mf78vKr0w4M+
	Lp+Jd0wsSiAZs1DGDleZ9aFwQBgh2Ax9M5/R3cH4UXrp2RCBKzJCylIYKRV8B6YMEmlXqbllVVw
	DUw0iGmIMhb8mPP01C+owgMdKp5d1gkiqub7oiFKwQ8VI7nUI2fWZBhLM0gMPwq3hSf1D9fGQzB
	cXPy+PcMO143Jcv0JvakofMrsqqy8ZEj+v41IDR6dQPvTqYXae21yIQgZn4vwcVrGg9ejOPgV0J
	q9RmvFvKRo9HSBHikBzMdI620mOkQ4gTE=
X-Received: by 2002:a05:6820:3383:20b0:738:33a1:8a01 with SMTP id 006d021491bc7-73ac3381e51mr16098906eaf.1.1798435708767;
        Sun, 27 Dec 2026 21:28:28 -0800 (PST)
X-Received: by 2002:a05:6820:3383:20b0:738:33a1:8a01 with SMTP id 006d021491bc7-73ac3381e51mr16098893eaf.1.1798435708307;
        Sun, 27 Dec 2026 21:28:28 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm20971747eaf.3.2026.12.27.21.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:28:27 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb_qcom: Use driver-local devcoredump
Date: Sun, 27 Dec 2026 21:28:18 -0800
Message-Id: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHLzMWsC/yXMQQqDMBBA0avIrBswoyj2KlKKMROdQlQypgji3
 Y26fIv/dxAKTALvbIdAfxaepwT9yqAfu2kgxTYZMMdKI9bKrFHM15O30S+qLLTDyjVNbUtIzRL
 I8Xb/2s9jieZH/XpN4DhOfrGmTXEAAAA=
X-Change-ID: 20261227-btusb_memdump-431f26f997d4
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: MbyEKXB1U96005tMo2PVln9DJJpJvh9N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX5vBRHSfEvt7/
 EF1ivO7AYTsxTEBlPE5ycqvHIFa04ZuJaLpmCcK4FzhoLZmyR448Wwp06EEDedAN27ptS+l/0mY
 5gcwEcf7HrLw8FdoEMThJmNY5rIdVQ0=
X-Proofpoint-GUID: MbyEKXB1U96005tMo2PVln9DJJpJvh9N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX7KG5mFNoV6q8
 mdMpw4m45tLAzByZ+6Z+7+MwXP5akEAMb8pRKglL5Y6VWxdK5iUhXChEEPCvnBZ0SK+kNi4kWQZ
 K1F/t7JjpN6496s4uDzMLbFBBfXVfyiNM/gq5l7mzH42TlMDwsWm4jVE3DoTD1qNdvLxKARi7j6
 YS6LQZeY7mnCJz1TZ9BRHrOMXYjzIKmoEqqFtBg+DOTeooM4THpEx6OZ83JKIuY9xYazL0CApkE
 bLFxs4sXhO0AgKqdnmh61yG6BjjbKZ0bqsZFzgEfIHtj3P5Jq/MKF1q0BsHUYNt2s5Lc9uEq38f
 FUAVgWvK41ISzQTcmVayWHeaK029jo0veTWPY5CgrT4JZftSH4lKJnKacFo8gVOdWwhJnX/rUce
 QapohQ6ZuOLB6giiPG7Xfx94dEbKVks+fEwKDjwfRBHaOgvheWZbdFiKNtzCJLCX96udCatkc0P
 lvfYNYpIABcNepUPa4g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f37d cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=kw5KG7rRAv2t7fhY3FcA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280020

For memdump, btusb_qcom handles it in process context after it enters
the stack. This series implements a simple synchronous driver-local
devcoredump qhci_devcd_*() to fix issues and clean up memdump handling.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: btusb_qcom: Implement and apply driver-local devcoredump
      Bluetooth: btusb_qcom: Simplify memdump after driver-local devcoredump

 drivers/bluetooth/btusb_qcom.c | 665 +++++++++++++++++++++++------------------
 1 file changed, 378 insertions(+), 287 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261227-btusb_memdump-431f26f997d4

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

