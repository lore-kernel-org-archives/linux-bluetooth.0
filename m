Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299802;
	b=Q8/XT9WIQf27ipJfsdljoYaIN5KCBTECqVF0bLHsskFlQ4heBl9L5DNUEAh5lBxpm+Vo
	 tcDO2BaXSf4jxgTmBxCvrjoxrZxA8u2fxqGjlvnyA83M0zZ1QezHF5k610D6bB25+iMBv
	 fhJT6rrpRPUawK08bApde5kjkup6l69O/96wGyzFXxO2aIPTP7dACKuWJr6AJkDU5xcUH
	 RXfi+UkLUyBZjacZH4BIoO9zDKDqB2vXWs/ypHaPQ/YPN7fpHCQzUb69WNg3r0fczYV0w
	 /syvMe/vHXZnUcZkmnYWNECgoUrszLmxGQyBg1MQpRM2uf7ZG9XPCXxm3XDjUkYuWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TE504ueWRjDXH88+rkWQShkbzzZmjRSdRBMjWxtitdU=;
	b=tHc3pfajFd7Q2wtiXjMiB54lqY+IS5H3wkLoIp3XkTol0fnzQBfX7e2A0Le9wDw+VF74
	 jwc6mEhlF149OkYTdbkGity1o+ONZIVXGn0xh3OMc9HrxSKrrfCy5ggx6OqQA/DMiDDMG
	 sennhVRJFyTcDJ69a32a6ZckJ7qONR2z1nwpZ6tQnaOhn0ipsv5mdwSN+0OAmZfnujYYh
	 uRWBoMVX1NF3LUFAJO2hRkvLuFWkllZ4GRddZq6AmDS/E8xAw3yWgtZFguDgBQFw1FSdh
	 T55ARk60K94d/0mvZ5g4PVHzCOxDIVvmPU/HjHEeN+s7OplRzQf4KD5LUe9UeQb5Slg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T89ONn1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3sdI8VY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B17606BE80
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B17606BE80
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T89ONn1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3sdI8VY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGogf3324521
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TE504ueWRjDXH88+rkWQShkbzzZmjRSdRBMjWxtitdU=; b=T89ONn1cHttEqOCh
	X8sYKh89/kkTi7GsnWi2vgu0Wct0fqZ9xp1S0Q9quoDK2MZWEVcRKMc2d+hqpI1f
	JPRvqDFQm5yCjWkFsfTkmZRnVqbIqtL1HiNK2S6Ef+fJgl2KiqshrKAhaL+I36q7
	OAJFQFdob4yzzt7CKApS0cAuw9jOHYc0SQWG1YxlJvmae+D4a+M+GA65wS00gf1K
	4sTImc9zjuNwv1IVB8cLwmaTEt0u63LdrkI5mrvq6fkYBcfGtZAMiwpFopz5msEk
	DhcOF+ky5PIpBfHF4+3UsEeRxeX5Ulk7D2cZcOr9cKo4L+0J74N9gcobAuD7Hy+5
	8XMylg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79s0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:00 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5727556319eso1346314b6e.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299800; x=1796904600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TE504ueWRjDXH88+rkWQShkbzzZmjRSdRBMjWxtitdU=;
        b=T3sdI8VYeCQ3Zwq1vv/WrU2Ii8RTxii3CdYgBXZH6Z9ADxzVwWNIZWnHLXV+YdP6fa
         Pv6v+kAnOQxObD+z9XM4Vmw7MMX+gwK9pOTxaF9RGR0EEdtRjCB/Cms1sq1ftNp6TkWh
         l7DCgfMQzzFK2CKbQBGWcSn8RUfzgz34V2vb1bbmzPkv5KgZs541B556y0JWp4jkO2Xb
         ZPvFudH6cJCsN+v+bBHVLN96fJdSuvqFMD6w0g2R9361xdOn/KQp7iZ8Kdr1S7FjlQug
         WhFwjL40VN3fnAb6x2NKJmi1zM1msD7rPiNyKy0XoVegULNrKaL7AXqYyTSGXOkum57v
         WRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299800; x=1796904600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TE504ueWRjDXH88+rkWQShkbzzZmjRSdRBMjWxtitdU=;
        b=chOtIIPq7OO3lMKpFqAiVeqeosbLKIqHBTDfCWjiKJ5nmQWzr/dsKJghxL2JZsQT2Z
         xrpNYvbbYNZ+qBwnThVdss6RAnc4Jj2tgnP79Y/+xJv0O7ZTt2ce1v6nE+QZa7mStXVa
         +UT0QhN57WHY3ut2G/ftmQ+RuiyFRS8h0SDDC39/fTLJ95Tq9dUkjDATa1tOQ4MthyX5
         PR14lwgwDttvu3eR1kBZZ1fU4RliqDEbEo10/E91lQf5yJKK4zm5eMWwrjfrfrvK2a4B
         D4uulqrw66Qr3AI/cAR88E4xtew4azsAK9A0HAuDEt0qaD3Y7c/xnNE7QW8s4HwekQO8
         d0Fg==
X-Gm-Message-State: APuU4Z/j2t7tMBfJp9zRmGTTX/7rcL/bsvF3RaI5r9dt65h7M7ASABUp
	g8MP5PRkRfmomncCHv2BbScMEQddMgOcFdThC0Y/QKoqyPK8QGOIZNekxj1uslXUClwGjQslMKj
	I0pOYya7lB/RnQrsCB4gdSx+eviP5CXjRElARySevBE+4LZ1aHRTLM+CageEQC8rX38bqX5UewH
	DDHlU=
X-Gm-Gg: AZFdTZe8t9dATJgsYYIVoC0TTnZ+30RUlCkQTano29qhiw1w91xmjvYfIuPZYj3/Dnc
	ywo3g6rXKm6M75pcDN9iF8Su7cULQCo3q31bR7gDyaeQKLUXpsTJO9+FybFkFKr/G/66poE38V8
	FurJjf0lz4whb9En6fDS0yTier3qNrmXzViCnp11kqCAlbBiHjBuudvOKb8IQ+wDxyONUmZsj7T
	2lBBa/wuYFC/2GUB1W3svNzQhLgX280SVVoUhmLIUK9RfX79UWB73qtKTXVv9UWxyhZhshEgvsp
	jPflKVxGBV1Lb7PJ2u8qw+VAcvsfGNpl7ILa9I1U7KypQWL0t7WBtqi5wXGz1dFco/NqURIfDH9
	ySAIYNOepc632BZW+HFFlu1/VHeRIO4qDztweeTQcZFv/DN8/0XDRFaB1y1BMxu1noX1frgPJC2
	sKlT78+vqFm0FkODv5yIY=
X-Received: by 2002:a05:6808:2207:b0:549:e9e3:9460 with SMTP id 5614622812f47-57f0ccb575cmr1919743b6e.0.1796299800055;
        Thu, 03 Dec 2026 04:10:00 -0800 (PST)
X-Received: by 2002:a05:6808:2207:b0:549:e9e3:9460 with SMTP id 5614622812f47-57f0ccb575cmr1919683b6e.0.1796299799112;
        Thu, 03 Dec 2026 04:09:59 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:09:58 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:40 -0800
Subject: [PATCH bluez v3 1/6] tools/test-runner: Fix TESTHOME parsing for
 short paths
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
Message-Id: <20261203-tr_arm64-v3-1-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXz0IYfwgyPAkH
 wKwb6YjpsxyAvP82ujYGvYVtufNSE3XTy3sX6MPXAX5CCcu4HolYxpFAzKRLk8OXMhBD1te0hen
 CLQW5W0JCL+v2d+qBVX7kuRHNTA78PKlfIxgCOyhfOIjww4xM0rLqoNjdd/S246NUWADvelto0e
 w1jY82srr9uhFdEgoTlI//rWaoInrTVrxyIt5nAqnkpxMS3KENJ3cYqHiTTf7yfL1ssWpiJd1DG
 m1B43C9ryVJNSl3ZVE4xHo8yy3b8gf6tMpJyrUXYcaRUXiQApjFyta0zKA40mIB/tQ0Lv6cLTIF
 iL+5pbpS4ItswC2STZ3rP2gXo6ECzBSDlW/aesDCR7FHxpza5me+ao/EEEv+ie20pWXeeTiqp1x
 XbUAfKY9luv2IgZbmrxN0OfDX1/Nm/kX8GGIp71nFfcNemasZAiKfGMxNbDpp+MCImwnpXCXiJQ
 +GuM41ivGi1w1lvgvmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX7ITBhcxGUT0V
 1HjOZBYZbXAIonmIcHa7AiGqxpI+mE9bB2JgQNq0NpaZYjlyqMtmXHoq0iidmFr5MciklYvKiWd
 s+Ft7N+p2d9rMj4ruZ9wZnt+6pQ+rjo=
X-Proofpoint-ORIG-GUID: 2KEem9WgTEGQjpiEGSz1XN0dtXwSwT-h
X-Proofpoint-GUID: 2KEem9WgTEGQjpiEGSz1XN0dtXwSwT-h
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b115c18 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G5P7SNOwV1t5QV8yHXQA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

TESTHOME is parsed wrongly if its value is shorter than 4 characters.
Taking command line "TESTHOME=/ TESTDBUS=0" as an example, TESTHOME is
parsed as the wrong "/ TESTDBUS=0" instead of the right "/", which
causes the following error:

  $ cd /
  $ tools/test-runner -k /pathto/bzImage -- /bin/bash

  tools/test-runner TESTHOME=/ TESTDBUS=0 TESTDAEMON=0 ...
  ......
  Running command /bin/bash
  New process 67 created
  Changing into directory / TESTDBUS=0
  Failed to change directory: No such file or directory

Fix by searching from @ptr + 9, the TESTHOME value start, instead of
@home + 9.

Fixes: e622e623de13 ("build: Add test-runner utility for virtual machine execution")
Assisted-by: Claude:claude-opus-5-5
---
Previous version:
https://lore.kernel.org/all/20261119-fix_test_runner-v1-1-ddad300e86ed@oss.qualcomm.com

Changes since previous version:
- Improve the commit message with command and error log
---
 tools/test-runner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/test-runner.c b/tools/test-runner.c
index 8a8406642209..a4d86a2576f2 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -2169,17 +2169,17 @@ static void run_tests(void)
 			audio_server = strndup(start, end - start);
 			printf("Audio server %s requested\n", audio_server);
 		}
 	}
 
 	ptr = strstr(cmdline, "TESTHOME=");
 	if (ptr) {
 		home = ptr + 4;
-		ptr = strpbrk(home + 9, " \r\n");
+		ptr = strpbrk(ptr + 9, " \r\n");
 		if (ptr)
 			*ptr = '\0';
 	}
 
 	run_command(cmds, home);
 }
 
 static void usage(void)

-- 
2.34.1

