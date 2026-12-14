Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248584;
	b=E3iBJR+AwJnuQIGK/ZVpGKRDHupHG1mIU3Ii1lIckpgh1dFviwBRf48AqUDeQYYcAYnA
	 Xe6QIpBt85arULySIcOibqBLLjFwFM9LqWTihNigBQllbc4Jk7NSYobzWGiDrbnTT5z9d
	 cg2mZ0kwNbeHKkkcV1y1e3Yi1bgrSwELqBShwLkxvV5gkd5X0RM+XToQ4yZ/JxO8bEO3w
	 ojBv7lokeKV5QKipThUMzYhvj33hTpHZL8oQLXpZpoOpEKMOCn5XNU7jMFZw4J+qAEFo1
	 UZIpCU+wo78F9ZvPD3mTIaFZLUL3eONPa9y0hIY7tYPGHTXcB0sQEJ+y+ayzALHwGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248584;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wLpxFETyenDUjx+h3wkHpMBtF5xiJswkZphjqD7yvFM=;
	b=t5B5jpnxy/mZRHykwipjUND5MiN9c4+JAYP9J6+69LE2gN2MWJXnM9YyEmgqRL9yYmkL
	 Ey0EyQFPK60xLob+WYE31rP/V/iq0RxVH4jVNi8qFNs8ymuvMyl2XJsrlWHs6D3YfnPOR
	 bWsC8N1wngR+8yJW4zyJMVNNSMMlZX06ajLto2UbHh1TNDgUki8D139Ot1R96wsWfCuD3
	 GgrqO8uHjUAoTTqj4r4lEE1ezXfG5C33f5R/C7ehjngQpkf1/7DfPn36j0dt4wMU1nihu
	 lby8nzS4zP5T4BEsyL9DonZrqxghH7cyNu13Y+YXEQwyd9jUACIaSLOWThK+Woy88zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMpurvKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MUFUpi3k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C4A606A336
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMpurvKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MUFUpi3k
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHhRC2785309
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wLpxFETyenDUjx+h3wkHpMBtF5xiJswkZphjqD7yvFM=; b=AMpurvKVC/mit0tM
	WdjsOkYUz+uKK8XP9OVYdGB+sXCfCY1HUVO9us3kBMU4fSnG/lg0IknX864OrWgI
	cQOtUFcfpESJUkhyPuqVY7n6YDZB/DuaklPoDTwLlHd9TFHfjvvcl/FTEZAuCLZm
	pRsSG8d7CgPsZIRorEZFGQTmxh/aFSzdf0uuCo4u+8h7slYHZekn+1GYMIHYqw2h
	P+LBDbteuOPxGgp2JAdXxBxVWOoNpONOew4WJURMq6JGzop+srOUZP0KEV3ELNLf
	9BhuHvGEiFdMfNoW4SG52DqWfGmEndtPq+ekoCLtd9OP5ToKgOJ5hJMPlruUIn3t
	sU4sHA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsb89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:02 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389adbf78b6so264981eec.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248581; x=1797853381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLpxFETyenDUjx+h3wkHpMBtF5xiJswkZphjqD7yvFM=;
        b=MUFUpi3kJRXJSIaFORu1/n5Q1kicqa1QajaPoF/RhyiHBVf2R4kIK4a/5NF98EGCKn
         7q0lXcdxZlh1Nwv5LBsuwGuYJcL1EOBzhBi52TUDGjD3o8yUApdXqKlYxYY9DUP8NwJQ
         yqZtIMatbtlqrS6xcuV/Wi11E/oG/fHL7eb38/FcpWVnyasqAIJzVRkAc1y7AHxIcFH7
         ZvuL2WWq7+oMAtezOtPpgRY5W+q5hDfnbCInXwGchZFJZYyrYkGHizyLkxT4KT+iZqaf
         DzU0epHvTdZfXC7sz/THYEYxyzHxmnGXkHACMFM6c+rwFxuimiHxGYSqQuX5eMgL1Ar0
         xRiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248581; x=1797853381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLpxFETyenDUjx+h3wkHpMBtF5xiJswkZphjqD7yvFM=;
        b=assOF8fgOsUaCyMSmXnS0jsDwqGkSlOGAu6U1UBzBayylxfFS6YyNWA89pch5W5dj1
         c4weuPO+VO5tBb9BwDzhbdznzuLyqWsPmSoZCgHnkKNuZVbuBsK0ZJ81J6nDxmGY/zse
         a+2X3DNq5CFRavDWLyd+uiEs7VFHZXANBmlhHx4sEcoFZTVwis/xTWlmGPoYh7yC2wj/
         JqkNr2+ZNZfhcSG6FyjELDw2mdboqS2OFIGqkyOmMjd4NkvJwBrC7nUa5AVET6Z6LVtZ
         i2OFbNeRuZ/kpIUtYIzTugs4U8jBGsrPblbuurfU+KUbETM0tk3tTd5AsiZQXGRc2gfW
         ixHw==
X-Gm-Message-State: APuU4Z+lRKcVTUqaLzKzZifySUKzjigydlL+T7JElixuNQyKTWiY7x9q
	bSmEHBvfCB5oWZxUuIEe4wYCfaTRoM/dWc8T6x175RtAPIKHS55RV1fquMDApOzi7fqJBhc0O0p
	UkBx2m+7K8OASZi7S9cCj3eVU29XIVweWI15gned/RPOJZcLne1d8qS46XM9N5Qkle6N9QO892z
	sjJRyStLHU
X-Gm-Gg: AZFdTZfxXvTAXhBEAAhaeAmCe85V4JrMaicvBCr0Et7y12SX8xtghdlNaKS0HJUbWDQ
	xkGHtQ7sT1TKKbWNmaUC5xv4nNKp6xeodUnoynjcCjyUNcdpwcPZLnrQvA8s8EMoYCahAtSOziA
	DIjxjIKvfd/zgF/KrlKSw8lTgMlvgV0Xm6wb/gwsRIVTT/MEImpQVzYWs9xhR8zIwM0DtWOVV+9
	K4zoBAs/0LfuPXq9dk1cuSxx+Oymgu0m4i7orhkgKGRfNI8fk3NbrYJOR5f4Y59qgvSstHDMOJE
	STO5U6a71ygnom8p4HZurYjOO+X0USM+i8IPKneQ8tM6nV2FBvR38PGCRo3QGlz6sokYYorEbtq
	rzlSF87PwGYfIUT/9dniL9bO2jlFFXkDmSdqdOG4UtpnWkFvCNFLxKY27jMzxxXJO+Hq26pGJj+
	k/1Bq4Ki3bRlobkZn1/JI=
X-Received: by 2002:a05:701a:cc0b:20b0:1b7:7b48:31f6 with SMTP id a92af1059eb24-1b77b4840d3mr840887c88.0.1797248581056;
        Mon, 14 Dec 2026 03:43:01 -0800 (PST)
X-Received: by 2002:a05:701a:cc0b:20b0:1b7:7b48:31f6 with SMTP id a92af1059eb24-1b77b4840d3mr840838c88.0.1797248580338;
        Mon, 14 Dec 2026 03:43:00 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm21992249c88.9.2026.12.14.03.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:43:00 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 03:42:53 -0800
Subject: [PATCH bluez v3 2/2] tools/test-runner: Fix argument requirement
 of --emulator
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
Message-Id: <20261214-tr_vs-v3-2-cd5a22a86546@oss.qualcomm.com>
References: <20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com>
In-Reply-To: <20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX/El/qyRrP0wu
 AQteyrj5z0pgVRaS+FrFbtb0c6whHfpLLuzKV3fOtT/cHy7HXjBaE9Eu9CT8vN3XA0bz3yGeqTF
 X0rF2Jr9diLpVfeuD4Sn9HH9OzKtsEl8I2dDO72W+R2O+hOMg0QgUVPnyf8UkNrqjyjMi9s4+kX
 bh53xwUAgTfFuyjeTCp082DqupjtuOTMAnFBFHMJfaAgfURzxboZ5AgacWNtL3SzpRrseWwcmLL
 WN9O1boGj80Ayu2jhKEmHtUZkJtxLeBhWrI0sEhYq2q+0YkfjfVawbyOtUclxeAzxvgaCQrnkPn
 Vr58uEoDB8KHuwtQsHU9Fv7borItK5d8w8ewSc5rlws5kj8TXmg6PSVLzXK+wMc3cU2f1k9sRya
 4nTT3EEjXavS4+tzg7k2FQlUV0SA71YVVSYhv0h5eOuZHrarjgE/kSEWk08Bgkd1DrSAPCIZ1sp
 jcpvJjwZO585xJdZBxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX4TeS1Y4HdwSH
 2hYzFiz+pJ85qZq1wYWrn0ZR4N4OUBy/diztfzmOEzCPU//Pon4C75zYL4dQNbSDz5DXwNYm6Ip
 R+LIrTrB872cp9C7Alw7hQOQSd6LRRY=
X-Proofpoint-ORIG-GUID: KY1PgM_2bKyybbO4JVkRUgW1ZWxQHy73
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fd646 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=U6VwtNmsAwkK1a1i9G8A:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: KY1PgM_2bKyybbO4JVkRUgW1ZWxQHy73
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

--emulator should take an optional argument as its short form -l
does, but it is declared with no_argument, which causes the
following error:

  $ tools/test-runner --emulator=2 -k /path/to/bzImage -- /bin/bash
  tools/test-runner: option '--emulator' doesn't allow an argument

Fix by declaring --emulator with optional_argument.

Fixes: 850003734a74 ("test-runner: Add option to start emulator")
Assisted-by: Claude:claude-opus-5-5
---
 tools/test-runner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/test-runner.c b/tools/test-runner.c
index afdce2b0ba1a..ae56aa4e9521 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -2338,17 +2338,17 @@ static void usage(void)
 
 static const struct option main_options[] = {
 	{ "all",     no_argument,       NULL, 'a' },
 	{ "auto",    no_argument,       NULL, 'a' },
 	{ "dbus",    no_argument,       NULL, 'b' },
 	{ "dbus-session", no_argument,  NULL, 's' },
 	{ "unix",    optional_argument, NULL, 'u' },
 	{ "daemon",  optional_argument, NULL, 'd' },
-	{ "emulator", no_argument,      NULL, 'l' },
+	{ "emulator", optional_argument, NULL, 'l' },
 	{ "monitor", no_argument,       NULL, 'm' },
 	{ "qemu",    required_argument, NULL, 'q' },
 	{ "qemu-host-cpu", no_argument, NULL, 'H' },
 	{ "kernel",  required_argument, NULL, 'k' },
 	{ "audio",   optional_argument, NULL, 'A' },
 	{ "usb",     required_argument, NULL, 'U' },
 	{ "pcie",    required_argument, NULL, 'P' },
 	{ "option",  required_argument, NULL, 'o' },

-- 
2.34.1

