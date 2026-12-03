Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299806;
	b=2GqlW8ndFozRPHixXe1iPQez1QK26Yh89SlQw/Vu7boDtu2GKAm5gQWWQj2qHlyaSwgz
	 p7eMKSqZSW4GsQ45WE7garR617aIfm5DVwR63cPnZ06EgXMN4tkHHRZ8R4jrkDpZ5YiHI
	 vxaRYPnM0xYPAHP1jrpuPf+iBaD8PDva/YvNOfW4fNarCSAt11hHuKTQ2teMamqaAWHoM
	 B/fGOxoBrg7TfTnDaLE9sLyabUddyWkLYp2u/msjQ+vXcxr16HS+MTb2p2/e5uDjQuXf9
	 st7SwhbinD8K1Sl5zqrdhJccEK+18KmALQgf6yUeCXhUIKPd8756feweMwsSBEdcpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UrKVf3iZbpgL8v+v4v/N2M2GSyXe5Kr9mQoUiBHFwCo=;
	b=yZ8M61YgJ+N5/viKSsZsVi1SXYMQbvbgOdRbaUB2eyiiJDmpRKXft4q/MOuxiwJ/OZez
	 8hAM1KOCpWvCzCYHoUFk1jGGX0tGq4FIVQU1wfZz2y6N5QF87jJVhTHcJUAq7P6HD1g5i
	 tPZj5pQQQpYPr2qlfahMSL0v1bXSxKdK+YSTLRDmjTKWPcbcjRbU4Jx5SDwy1nJBldyNP
	 E8ENw50bkVOkXeRyEI1ARPv0QNhSuYQj/PlRiLdX8DeWfaKzTp+zw23tppstgUTWA7UAB
	 +ngVqBgupG7yp2zxcBD5GBYHH2xKJq2myZ85GtS9c8KKnUmyb8kTIY2fE5FphIkpqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VUdg62jS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8KR8WX0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A46606BEAA
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A46606BEAA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VUdg62jS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8KR8WX0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHHO71091188
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UrKVf3iZbpgL8v+v4v/N2M2GSyXe5Kr9mQoUiBHFwCo=; b=VUdg62jSrD+aeJj8
	PAVZGuZbH9xr8AmSI3N3FdGtEsHPqoIuGK7fNqgPxwRu8sKsSuq2g2KwIH5W8uNx
	LgSkz1Vq+9zOqndZ+twDqgZ0n0OUVMyC6eeQw+jxUHt6pzCfvtituMWTtAh1xBqa
	MonB0IEMjp5UM8vRj0giXZjco6Svb26IYeLdNkokdc+CZZv6/D6ehV9ZHNbNMeu6
	TafeJtJuyTZGs2tTX20rDEFEXDHjKkOpFijRKY1hA2wBY7Cyp5rZvfV1C3um9kdP
	UK1lu+cSIZwZfc+gW5MNysHoPLRrpbkSXHK0CUyelnpjDvCLPNeH7SFYu2Ya735c
	GjyyeA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdte2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:04 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45f00527132so4546499fac.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299804; x=1796904604; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrKVf3iZbpgL8v+v4v/N2M2GSyXe5Kr9mQoUiBHFwCo=;
        b=B8KR8WX0/D7yVOu2lxvuv7COI//41hSq97WjHdCX0ZWXlPoI3bJIOfrpwGlTxiMbl0
         StaeFYT/h5h2tH2X8rlkp5/uGaqsTx3LeLm4e5zZmV0gw+2w7WstaWaUnauqnAl1v3si
         MHZW9OhuYXWYIwtKeNYC9BADoTwXKWnTdLbP1SG/OhYoPxIScGFTOcZ9PJDLWT2QOcvx
         O9s4D4hcCdGaCtWwQ3wz8+YoTMosKojae9GrQEWUsGo+3VVLiTVaMsA+hg5j7CTmUYhh
         w+qY/z0MpX2Cc7pw/3CzhBjvvr+mZ61KJrZxSMYcL5y5KUbAXo0ojb0E6mNIlgTm040H
         +uNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299804; x=1796904604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrKVf3iZbpgL8v+v4v/N2M2GSyXe5Kr9mQoUiBHFwCo=;
        b=ZIX35hr1YreZNSRzRsd2t8DE8dQh4HWm5cdqMDWrvzbl42YrLiWdF4FtAeDXS2oK6B
         LTaoiaQGS/nTBwSDhzB+Mvhl8Adl0YdX2jX8EqPayuuXhteDX0nzD5IE6gBdN+i6Rkuw
         jukKKNw8+B0up2uXK4zrG1PUszN3lP9U9qRIh/WLLrhI/up/H6N2fgBrVoWK6BtadE9X
         dnX3W9jZun/ybEXh7+LBiphyiJpUWZqmsrhgZHlzzjgDLbwKVPLjHd0oeEXqY1mOtEGZ
         xxYr094pRaimhBu/EiG0x9XBCRanbvSbdchIEmVSBm5SJJoLNofe/MGRjmJFHlRi25qD
         FZ4A==
X-Gm-Message-State: APuU4Z+2PVau+criS650/KDQ68tMkhF2sidFCcLpPpDeHI4UTQf68gVf
	ZLPGJowybFxoloNoHHSZZTpoEj6dkExnrVWEpDetUjdBkUGa/5KCFGBMMQd7jTFBwEwUpXyyArg
	/oKM9fmi3h3ElxkhfrqMdaAZsYP6uwKcXHXbgJBkN4sMTwag062z0xrKfR3DkUJDu2xbU2po=
X-Gm-Gg: AZFdTZcnUEcSgCz+PCR2hsdjV/xjwLMPplCLeVCu/mpSIBBzDx+hgS5XJc2Hwud8GC5
	W31zAglGkkZOLbBRIuaA9UA6MQPjvRVzhDGJMkZ8jaPrPnwShaUdm4JNPhNu2yuQ+J5C10nLHZV
	3QlOSjC2XPbCqafQxhcXr18P3bFtUs27eaRjo2bs4XphjZokdw7/f+Rjj+s+k/z1Vt/cDhQ4JgZ
	iN6qvhSBbGT+YdXIY5x9z1IPILuRe8yF0F+WShfQI7TM8+B7paJdskRsA7tgjRty8wGmIZ4MfeE
	vJiKM9TlqX7urlhViuOeBFeoXmMZldINOb2ignYlEKuwree5B/xXdz6v4MAXH1yPaVGEPIHdBZq
	yHKKFmYxSX+SVI+T61YDzZ0Q2G99+TWYLGGpFvAXFt6O+TZXe5DwavDO6EFvruMsslzRfrwic+m
	NtXJegO199E9MND2oPYSU=
X-Received: by 2002:a05:6808:14d0:b0:574:6f37:672a with SMTP id 5614622812f47-57f0d4b3301mr1855086b6e.4.1796299802345;
        Thu, 03 Dec 2026 04:10:02 -0800 (PST)
X-Received: by 2002:a05:6808:14d0:b0:574:6f37:672a with SMTP id 5614622812f47-57f0d4b3301mr1855049b6e.4.1796299801888;
        Thu, 03 Dec 2026 04:10:01 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:00 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:41 -0800
Subject: [PATCH bluez v3 2/6] tools/test-runner: Fix termination of the
 emulator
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
Message-Id: <20261203-tr_arm64-v3-2-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: c1ku36-0SHXkAqkzkmRg7C9LmXxCUUUY
X-Proofpoint-GUID: c1ku36-0SHXkAqkzkmRg7C9LmXxCUUUY
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115c1c cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r6dI4-qf353Lnqhz0U8A:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX+iHEFCuZPMel
 wJ655GA8AxOXORF6LmB8nl6zklX/MzCG1jmFF8CuF1Dq0JdmCvqdxDFlUOinnaPuLrbOozCdN2y
 QClu3TQeM+s6aTpYWmtyGamhKa1xG1E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX3wKSqV54BrA9
 o6TCIFVK+/plkH6enefKZe1ReVCoXRDvgL5/0oj0qJvoNuXF8C0dPzOsVB4ppm2hBEDVbt4XeX5
 JWaVxUcI53Xh0ax0VaRb9tZ8GvMtNcA05jYakSca9zAfuzjgeJhoENXkbZdCVwJ95FchCpXC1jr
 inzHG+5tvu8GM/FFGbZXNphnQDN4t/cWFnDqgvmmtuWje+ddsnAyRNdUhCGCeaVGGD7i+RVeuGk
 lbzzlLmvWgxO/G0NtHGh442Th91vKmL/w+cxIX5M0k9K6COBaC6o1GTKhmG+LuE7BaFEPvyinqc
 fHcCINxrIfWVuDDLdkzZnSwExIyCNJxK5FuJRIQhdaVOMf7TbXt14x3D1SMe7SP+fBlCXTr0fLR
 QkTdFZCPjt1Do2gMeA/eWkLwO9yENjeA/xO1XebZVVHvb2Gwx8uRhp28GHOv+t+vFHQFAVQDHNf
 zm64Uf9bs3N73rrSwxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

There is an obvious bug in run_command(): it intends to terminate the
emulator, but wrongly sends SIGTERM to the D-Bus system daemon instead.

Fix by sending SIGTERM to @emulator_pid instead of @dbus_pid.

Fixes: 850003734a74 ("test-runner: Add option to start emulator")
Assisted-by: Claude:claude-opus-5-5
---
Previous version:
https://lore.kernel.org/all/20261120-fix_kvm-v1-1-234e5043b516@oss.qualcomm.com

Changes since previous version:
- Improve the commit message
---
 tools/test-runner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/test-runner.c b/tools/test-runner.c
index a4d86a2576f2..fcf9621c3505 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -2066,17 +2066,17 @@ start_next:
 
 	if (dbus_pid > 0)
 		kill(dbus_pid, SIGTERM);
 
 	if (dbus_session_pid > 0)
 		kill(dbus_session_pid, SIGTERM);
 
 	if (emulator_pid > 0)
-		kill(dbus_pid, SIGTERM);
+		kill(emulator_pid, SIGTERM);
 
 	if (monitor_pid > 0)
 		kill(monitor_pid, SIGTERM);
 
 	if (serial_fd >= 0)
 		close(serial_fd);
 }
 

-- 
2.34.1

