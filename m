Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963457;
	b=4xGLd9aUZQgh14r0POaWeeddqKcLGHVSk66Y7vspHom58PVJ36r1SPZJcvyciFCSimd+
	 obmZ6xIaagpekXixVEq/8iTJ14HkcKcWOBFs3/u9moeO1CNeVvWJPghBBtUC1JIVATBec
	 nh41uDQGYlWRuxgsfnd2pzGAaeKeI+I020j/98oo7TpB/mFhNFyi5+f53uiGHjyxxHOIK
	 qisGCO7QMmMP8NuWQYHQevmRxUqm5dePiMh7ou9DNL0PZl7gcAP6KCcPYAJWlYuj2Hkln
	 sXfIhxJZDMYj9i7qO3ATm+UWUHhNcGJpo5BPd2/LHc0oyo6zV2yB5fCQzZ8IFwamf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=63T9A0D2A/zbatCNqclTCDoh7gTScvaPYHgHdQKLwbY=;
	b=quo+iLi+fJ9W5OqZ6lC9r8Beyk12ijASPrtsQy2THSce4u0oxAxE3+ie1SU3P3OqJAU3
	 QHPfEJQADy4TYwCb+4G2CVpQpyMftW0vvORY492qoIMqDOotRAKdNl/b/FCZGOKgwcBFi
	 dvgWo4WI/LJqo57UJGIkV9BuH6fhcKQDjSLNfBRji9LDJ/HvrfSNT+Y+DZ/fPVbIGtvFA
	 7XGKXdAUR6Jo9tlKE+d9vUsz3HP1RsZgYvsFjd5p/CZDq6cKsdMDpit+hRBDpKsGZHTBv
	 7w/TitD2YAZEwH7rdXACKR2NND2jJAOXLaiWc4iUm7Z5qxX0P6LlXl3j53c8VngzZhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZCq8nUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmwrpYdB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB66B606A31C
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 14:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB66B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZCq8nUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmwrpYdB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALF693587970
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 14:44:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=63T9A0D2A/z
	batCNqclTCDoh7gTScvaPYHgHdQKLwbY=; b=lZCq8nUbDx6GHb/zB27YmY5UUJ9
	/gMGzLdZ/GbvVvtqAUKrTHgIRxV81rdtnkRT3E8yzZrFjTc20t4sd6xDikoFqN0Z
	e2SpTpn8xz4/ACylNShKJvbPQSKb4/bQtLVnTRstIqLDqCwrO4yvC+mBT8ISneAd
	jmO2HrXA+tfoGQTaRi1qAs3PDUyFcVlXMSA1sD2nZVb4JS1hYqFuzvrfbv8Qj5Zu
	Nvp5aBEhBPv3jJLZJGi9Vh7V9hj4Iy0uVZOYiMjap3aiXbUmg9wjMO/4S9kH9Mns
	TslMNmVxRmboYIK0kEHE2qMiYYZGp5ZQcKv169G1g387Lw5UFzeETKq8f3w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6333hd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 14:44:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869c59c491so636213eec.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 06:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795963455; x=1796568255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63T9A0D2A/zbatCNqclTCDoh7gTScvaPYHgHdQKLwbY=;
        b=OmwrpYdBuFQmQTVdIpMKhkjDbT6JbEIhmsyuFarQFbjdAseyaJ6JsyYzVwqkPCoJkj
         F+HHV/9kisBQ62Rbo1478kPHfLz8qDoCVW/05DK4nigdrZlUuiQ2sbsl73EoMOshJt7d
         0SL3l0Ax/g7+rE05E1qevRZJYZj14Ssfn20JM6871fElPkzCO3XWA70MfhxV1vz4aZLZ
         hWDmNc6A9Es7LoSQmSFqaLCamRudl86f2QOLJH6VdYrtvpog4cRJQNI37U1ziv+fIjh3
         foqt/ou4gyXnkHrZ8ex6LycIKQian3+rfSr+UmDJFXA1gIu48ICfA6PGaEcxY23SSAzu
         qoHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963455; x=1796568255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=63T9A0D2A/zbatCNqclTCDoh7gTScvaPYHgHdQKLwbY=;
        b=O54Yi71EzX/uT5cJpJxeqmaOGE1CNEEJzW/aKoZky0zcDyvr+wFTO9+wWEI5IeetWU
         SoKhLHw7D57Pxqwz/kOmZ4JFfCVjcr2C9hkVz17K8vSOu81sVATcbnUqD0NuKw8Jn1k4
         gvk6ca3sAHNbxAr8WdMKSrsveD4QO4GtNBKFe8TxVh0EvF6rM9O/2JFiMWGnfI9N7pj7
         JWQUjB2bIgowcmUCRyqBgF5+fa5lzXh8dFIMJDwBdf0K4lhcFF73ajuyQlCOkCjfTuGi
         /Yc7Zh8+Smc9pLcT3gkFb4adZeHfNyZ84nJ0IAnUYcu0x04aXfmCvYVlnLjO8ii/YyXt
         s5VQ==
X-Gm-Message-State: APuU4Z/AGhOgP/E+0D5L7MSQb23HxgKegiuP8PMwlW3ydUPn3F7PiGVk
	RA32xW9ARbQLAPj3ftulTnb6IzFROiym2cAl1Ld4X77ydkNPHP8bgmfg3+eljcEttYR/PpFs23a
	P6XBLXamdskPZxGPc750AHTsI0LcGQw3BEQoN4vF2aU6iLwD1xPnB+MsdkrLwNocd9b9qFiz4Vl
	N7a/g=
X-Gm-Gg: AZFdTZdkjnbTSx3foRwsqe95DwVEIW7jtJyyaiX72HUZ2NgKcCrWgNzAHgsbDPmiIoq
	ndysvj4dpASPev7hdkSqd9wKspjjRpiMGoFsxd+l5cE8hKktRZRVLienRabpSoJrAdTSBK0Y0UT
	hLtZ7V29Rauw81PSZ/1eBOgKabg0psOGySJEVAo0p6374eRe+3rtnDp0Emk90lfRtQ3WEhJWFVO
	mgsrPYOHiW0BaqzKiXfyRik8DUo1yNN9DUqM93RIudeXTbqQ+mXmPjeiitcFvrEb+DeBaAR5WTR
	yqZvVgmjhp1Sklw8U/3ISuz8ImcsahjZgVlqWjEdaWUIcc2UUUBSBfNTYZPwFQwjgenNwOW8/qu
	KSjHGHC2dxh9yEK7In2JSL9qAswPr0dz3J20X/7YRmEb5zbToYtOTg5LtjuyHG5kS4d8KPYJ0D2
	WvK+DyGIz2l1RuTO1ngqw=
X-Received: by 2002:a05:7301:18a6:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-3856e84e391mr46997991eec.1.1795963455241;
        Sun, 29 Nov 2026 06:44:15 -0800 (PST)
X-Received: by 2002:a05:7301:18a6:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-3856e84e391mr46997961eec.1.1795963454657;
        Sun, 29 Nov 2026 06:44:14 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm86123126eec.13.2026.11.29.06.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:44:14 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, pav@iki.fi,
        hadess@hadess.net, Zijun Hu <zijun_hu@icloud.com>
Subject: Re: [PATCH bluez v2 5/7] tools/test-runner: Allow suppressing noisy bluetoothd debug output
Date: Sun, 29 Nov 2026 06:44:12 -0800
Message-Id: <20261129144412.3394013-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CABBYNZ+oVaMvVEr8Kpg+tzuJSYXqUFwLXa8fdS33zqmowqb3zg@mail.gmail.com>
References: <CABBYNZ+oVaMvVEr8Kpg+tzuJSYXqUFwLXa8fdS33zqmowqb3zg@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1OCBTYWx0ZWRfXyEYh/z5i9sA2
 VxxqZH6I4AY2YWFWggDcc3n7wXIXytzvab7Qaw1T0OgO5R0Yvo5XTp07de7KkPDipHMEVSqg4bm
 CsMj17XqQfGvHbIDQBwsXaznYaUnQDY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1OCBTYWx0ZWRfX/0DP7+6enozN
 SCBXHHaASXzUodl7MMOyZFl7sRnL8L6N8kQpblCV1tkJpopZ+A8+5HNWpl8rn88utOY2vVU/wTN
 cebYvgj0QDIetInKufV/Dpiu+xC3hB0907F+tR5FucYNg9PVX3Bki4PozpWHrJSLO5Gav6V8CKv
 WKXwSKQNW4W1krTO1Ay/1SPj5UOAvrjstyUkTbLd8UQBp5EFVAeVJov/1BUSFoKcGHpsWLpFnTI
 eOWzEAc80kvOXBkXZ5fiDVqZKz3LV+9KGN7IEz7L3WVgjnlONBpDqAtYC41I59esdPFe5RUF0XW
 +nvGh5+O4/ZzNtaZ9kugvP4BM/bfuYd0Ln5TZX5dWE0nqs66xbHSMSceh52g8OjxlhLmfbm5Fx2
 49iLucLbAEYT/Dy4yiZxJERJSMN0bMHlqkEVJZuKXn7FvtVfrBd6An/Z0SqCZcXbEsCo4nsiMdh
 UHNUzIFNfMGD4eNb+bQ==
X-Proofpoint-ORIG-GUID: Ha4uX1P54zVy1Zxfyug--whI9iz9rd0p
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0c3a40 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=D9ystn5ckvzWScmphMsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: Ha4uX1P54zVy1Zxfyug--whI9iz9rd0p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290058

Hi Luiz,

On Fri, Nov 27, 2026 at 11:33 AM Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 9:45 PM Zijun Hu <zijun.hu@oss.qualcomm.com> wrote:
> >
> > Add an optional bluetoothd run mode to -d, e.g. -d2:
> > - 1: --nodetach -d [-f src/main.conf] (default)
> > - 2: --nodetach [-f src/main.conf]
>
> Let's not do that, the logging is actually important if there is an
> error. Perhaps we can make `-d` take an optional path and write the
> output there rather than omitting all bluetoothd traces.

For test-runner -d/tmp/btd.log ..., is /tmp/btd.log a guest path or a
host path?

Currently test-runner starts 'bluetoothd -n -d ...', and -n makes
bluetoothd send all debug logs to the console's stderr. To write them
to a file, test-runner would redirect stderr to the file. Any other
solution to suggest?

Could you consider this instead: add a new option such as -D <log_path>
rather than -d<log_path>, and let the optional argument of -d say how to
start bluetoothd, e.g. a comma-separated list of bluetoothd's args?
