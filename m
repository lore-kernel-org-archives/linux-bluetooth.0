Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299810;
	b=LV+/dp0q7xRwpHgonmFPasAiisUsFT+6DCfh08JYTN0aG5z6rDOxmY969s+OU/zVy7MF
	 7UNQB2OEOSKeYViDB7LRuVgVmnU/VxBjjKw4PcrH8Mnm1QW8HVlNz5QxxAXm87qnExZ9z
	 bLSL4i9TbhR+eHHp6NdTxAFdwRTUkeo860CrPHu+yNrWfj/luBJIjKY8YYpPWkhWH0E5x
	 X9Q7yO5xVx897A4MZ55PDMCoeWqgE1SngkGy+JKE41JRXLce4A+kGzkNw5duupuDm7KSg
	 lRkgk5mTTr+83BhTOWBimixzMnMLmZFgtoJCYMJ4poXiW530BpqbXUZqF3izglwzQcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299810;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U71Ewx/uIWWNNt+RCX/Hph0rkSQIBiatqHnW++WT2bI=;
	b=BUuxO0aQezJqYcXqkHCBoF16vCkTmJFV/gwFmXyxnFuQFYpCpdzDQbEwbWxi4ZBlVKi3
	 a0iAPcs7JDq+/cS6j4oIMSnxuf5FrJoh14g6bBxBRwejzCFdProu7qJlfPUiwFfPGrrLZ
	 xdVBk8Hh5EgQW5WyLBpdOvnTN2GxASmGaE+rIo3aZxRVRL1IejFyI23TgC6P4+TtcnOdd
	 qr+hNR7qXA/QNdb4M9mK3zoY41MIXwxnN9m49ym6Zpi5omg7dzCzZg9zCOSBlqfvlyZ4v
	 GBljZ5LybHg4D6esirMSoAvukuyTnHhB9kGpRFrwE/BOdVNApSdzipdSiIe64uX3spw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oD1CGgV/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LISYyBZa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E11A606D171
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E11A606D171
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oD1CGgV/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LISYyBZa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Br36J3390488
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U71Ewx/uIWWNNt+RCX/Hph0rkSQIBiatqHnW++WT2bI=; b=oD1CGgV/z0vaAQpK
	4ozmmeA3dZCCvY+JdrGYBjqjG+PexBt3w/cVE2nQgAJoKA2QxryL+cK2XY8ClVZT
	cn9aynuiIBkjpSmNCtu3mYhVaZy3AKncpfdFeCATG8aoN5t9vZb/VFXJmV0O/5k/
	ckj4++dVfq0jCTKnkk9h9ZB9C+V0Sy0N3/1q7eYBOobptRRmOZczrRUx6pulNolc
	rExptvX3wYWIGh+5Nj+UoCHD61O/MsbTPe9DIg9xYYBopU1UC20Au45HKOLGAKA+
	QigsRY0V/BNNTYe/532TNtO9YOMDNrsErudmTZBl2sTJF1t65dF8KHp4pHos18Df
	h5HBzg==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq01xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:09 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e5918fb57so1670407b6e.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299808; x=1796904608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U71Ewx/uIWWNNt+RCX/Hph0rkSQIBiatqHnW++WT2bI=;
        b=LISYyBZasg8p3oNJmOv8YGpv8OEZeoc77kkXOaAykvsJMKwN245RmofvJjhrUN1bjp
         xogXwMa/zmPb1I12sxzKCEsI1Xp+Sfu7Tw1buBJKnkTvRkQcP5jDo4H5gs1wrVt1w4hK
         12xF+/+LpjKhFnnZWoUCMVrhppOPn3uvZXxf51zbhfwocZU2yVHnzHOlx946K5VafJNZ
         8v8TrAEn0IffdY4unE8xwOm8O2q70bvywN6uFRWlUY/qgE22rteXbfhSNYzfsu5qBtRU
         xEJGoOOwVjXlpClyBrK2foIDN9WWlbPVD9fOLSGyJvKWiKmKnHskJtHflebBEzfPHbFi
         zwJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299808; x=1796904608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U71Ewx/uIWWNNt+RCX/Hph0rkSQIBiatqHnW++WT2bI=;
        b=o4DhDOyI4koa7RNwgPDnpqFcNfDsar3o2c6RAyDJ3OEoVyJCHSPhTVqpixnjH1Tj1J
         PghvBPQN1MwMlVLmKohYYZXXbo/qr0dp4XkFrgDtYBaQpa4XlktgZHbWqJ+18SnEiAEx
         v9OMVScWbNcy8bjIwI71dfoSOd/7HfH/2hCPPM52DbMEi7FOdANUa2kf7IVN5c6vXWHR
         0IJC0OYAW4p6HXtKVMs7KIwYaRQHBpQ4pFaFZ9ZcNX6JtZp/okb5ShimgS3dx0pk1OsP
         LxXYIikMbXt0g24T3qCkfFY7b7zun88EZIW4fBcjmKckhToaBTDFDGcZuhoIG8HmbEHt
         ON8g==
X-Gm-Message-State: APuU4Z9wq8Ws7ZaSoONWijGUJxxAS+KG8WvXFCPIr0p1uPkqKEJa+ti4
	w/730ERJlUQ+w4lsD8obHIm2wFt6z+XS+bcVGRCkgvG71qSGx4r5kuGUH1xraz/1J97CdhvDLxF
	mvKZBP3c/6zT28H2nylpV7GZgYjAFGJui/THyqZ+NkqN8jXhJ7ZP3LcaJyxRoMjDdnB0IJD8=
X-Gm-Gg: AZFdTZfbxJXntdAhHm1umSo7MoQ0naq/dHnX+OYi+GBVqX71cX904o/YcBur+iBSU5Q
	qkye+djL/iaDZrJUdMZpNDejByT6zzTAnqy1kqak9zX8NGfwcUL0VxX4s1Jc7UCCgwmTAPAcdpC
	4oRBdNhBN9pHTVgHPmNgtjWqUWM4YcRd9vM6sUbqrwUoug0rcQ0YWmt4dBFp05hwg4CdRnsmuCt
	VT4lLDskBpaKs45N17S79fmsrPTfQWgpnbiH8HB93Z7wolBMrPsAnPHIHEVqlLIoz9O7sALLUA7
	2IJ/HSQtwLbMO71eJJUjvC50AneYZJvuW5C+Fcn/MBMRczQt7Mq0Gkb/qXUfVzEt1XP3rjQMoFk
	ouRo+51J00/IO7b7DHehY3miUBYXxEogfLM00A6gvyow/pI9k+gU4jnU/Nt9ATWo5fMly8pv5RV
	wFSq0MMqOZda1ByImkaTo=
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr1947816b6e.6.1796299808558;
        Thu, 03 Dec 2026 04:10:08 -0800 (PST)
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr1947787b6e.6.1796299808160;
        Thu, 03 Dec 2026 04:10:08 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:07 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:44 -0800
Subject: [PATCH bluez v3 5/6] tools/test-runner: Fix snprintf(..., "%s",
 NULL) with -a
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
Message-Id: <20261203-tr_arm64-v3-5-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX9OCq6tMnyFuG
 Wog+3bCCpWMhC3TxnLx69/PVmD5heEM8uLoy73zSL31qu2V79aYvsBUqGLK+5kQXUGuZsB1EA8n
 Wvh2eiRtw54kYUsQQRdxUZN10cTlTAA=
X-Proofpoint-ORIG-GUID: PoooHMr2aZjTEojHoIr6NCgp_MKRFJ9-
X-Proofpoint-GUID: PoooHMr2aZjTEojHoIr6NCgp_MKRFJ9-
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b115c21 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=aUT-qO4hWwOoQgJP7AwA:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXxWDQjuJ9mA5w
 bywSuGHSZjKJrG6CMxhtrn9nOCfoVPdzf+Mp3FZ9/2xOvXy0KL0Ydx1pAEYtv3s3n0waowKbKRU
 cW5CjXVlSHmy+KvuLw2crOATymEJH2MnNHeePpaSSk1RtANk3GJIIhxcYlb/HFgxGoWJXP7RMYa
 KYJMJ5vItr3jialkdVnVe+xgcJnHHchPS2cGNXxUIjFPPAl/HeZ+v2wWvRN/TCQdbFHmcIiw7Js
 K5GNfWk1iDIlzDzwuFzjMjstTfrlRNpE1VxUcyO0476tLSl5j5NToIqajuHYXnH1O5h9FzxxqV8
 VtxtWwmI18Mn76qLquDcXbpqmXSVaWhnL8jJ80KxcYgqhdIwV/r3tyrRTm5tPbEOSYFbdriEBOh
 Vg6CI+k23fHIMYwXoyjtWUKiWhrptHKDI63ShWmk8nGOT8oGlusfCMTro7xANVpxOj//9SWSBJe
 oBG90QbZ79BH1vRnfjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

With -a, no command is given and test_argv[0] is argv[argc], which is
NULL, but it is passed to snprintf() for "%s" when building TESTARGS.

Fix by using an empty string if test_argv[0] is NULL.

Also correct the messages for the tmpfs config mounts, which are
mounted rather than created.

Fixes: 1856a335d8d6 ("tools: Add testing target to run all known test scripts")
Assisted-by: Claude:claude-opus-5-5
---
 tools/test-runner.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/test-runner.c b/tools/test-runner.c
index 3c3c21269984..2b84e36300d4 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -392,22 +392,22 @@ static void prepare_sandbox(void)
 
 	printf("Creating new session group leader\n");
 	setsid();
 
 	printf("Setting controlling terminal\n");
 	ioctl(STDIN_FILENO, TIOCSCTTY, 1);
 
 	for (i = 0; config_table[i]; i++) {
-		printf("Creating %s\n", config_table[i]);
+		printf("Mounting tmpfs to %s\n", config_table[i]);
 
 		if (mount("tmpfs", config_table[i], "tmpfs",
 				MS_NOSUID|MS_NOEXEC|MS_NODEV|MS_STRICTATIME,
 				"mode=0755") < 0)
-			perror("Failed to create filesystem");
+			perror("Failed to mount filesystem");
 	}
 
 	enable_printk();
 }
 
 static const char *const qemu_argv[] = {
 	"-nodefaults",
 	"-no-user-config",
@@ -927,17 +927,17 @@ static int start_qemu(void)
 	if (!getcwd(cwd, sizeof(cwd)))
 		strcat(cwd, "/");
 
 	if (own_binary[0] == '/')
 		snprintf(initcmd, sizeof(initcmd), "%s", own_binary);
 	else
 		snprintf(initcmd, sizeof(initcmd), "%s/%s", cwd, own_binary);
 
-	pos = snprintf(testargs, sizeof(testargs), "%s", test_argv[0]);
+	pos = snprintf(testargs, sizeof(testargs), "%s", test_argv[0] ? : "");
 
 	for (i = 1; i < test_argc; i++) {
 		int len = sizeof(testargs) - pos;
 		int n = snprintf(testargs + pos, len, " %s", test_argv[i]);
 
 		if (n < 0 || n >= len) {
 			fprintf(stderr, "Buffer overflow detected in "
 					"testargs\n");
@@ -1243,17 +1243,17 @@ static int start_uml(void)
 	if (!getcwd(cwd, sizeof(cwd)))
 		strcat(cwd, "/");
 
 	if (own_binary[0] == '/')
 		snprintf(initcmd, sizeof(initcmd), "%s", own_binary);
 	else
 		snprintf(initcmd, sizeof(initcmd), "%s/%s", cwd, own_binary);
 
-	pos = snprintf(testargs, sizeof(testargs), "%s", test_argv[0]);
+	pos = snprintf(testargs, sizeof(testargs), "%s", test_argv[0] ? : "");
 
 	for (i = 1; i < test_argc; i++) {
 		int len = sizeof(testargs) - pos;
 		int n = snprintf(testargs + pos, len, " %s", test_argv[i]);
 
 		if (n < 0 || n >= len) {
 			fprintf(stderr, "Buffer overflow detected in "
 					"testargs\n");

-- 
2.34.1

