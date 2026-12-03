Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299800;
	b=V8gLd1TcjoAbeftfgugbvPa9azVobvaZv+sEDougCp/ch9Li4lUKCNqVv0rAxtYUjHlg
	 V3jH9tRFGj8OvWQ+/f7+rOIaHbHv345F2VTRQcXAanWFne0+WrOaD+EnfxwQfkhDSvntX
	 2POSd+ZXs7RdJyQ9ddqC+kRiwxzZ/oPDmHC1g1Wcqf9ZwRlW5OPQrVmxYcsSvBND5u+Vy
	 3YcFEMB+YE+lu3FrL14YrTXAH7ahVgQHR53TwtGwIH/h6KFwP5zP4QM7foAxsjz5W1u0G
	 mFfbeZ9D8/mtN4u603a/dpZygZ5zKY9JvtI/zHZAgr0LQz0KC8gRwe8VDfRiiVWRPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=joGqkFyXbLigQKK+QY7U9drK3UmE0GvCWvkFNKBmkG0=;
	b=gCjv/wI2CNcKE2NoexWWKZV7OEsVRPatCLEdfcINGWwrVys7SSHCsAbyCBBKP8tzNiZI
	 WVmVag93dbwks/t5MetAkEvvxbFdVHRVX3wEw7PgLiZjD2i8YS49o7zfaG1EU+STYXYTS
	 QB6iKq0THIKvuEEvpjsIMnjz8Oy2WGwPkFMy2CQCgBuodXqs1ETcP8hlryaVhsPx9LXKF
	 7U4zvC+YOW5ogLYmE/nthlWXreWOPBdb7Zup0hNTmrjZ+Pn/cj9G0WSzitfLh4MA3tu9A
	 25zw0FiOgifRmNreqITuXJo/QIKwA2/YnmPIF+sVXbyTCjZD93W+4FC8YNjrCYCFcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TBkaVN/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="avyAkuk/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C76606BCC8
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C76606BCC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBkaVN/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avyAkuk/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGC031683744
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=joGqkFyXbLigQKK+QY7U9d
	rK3UmE0GvCWvkFNKBmkG0=; b=TBkaVN/E9sn9EnxLghPiMilbAfa0tbnYGYrAFC
	RIKJEQeC3xn4aWPk7e+6VC0hUgWCX3TM/tK/owTO36gHyDK+k6rgxAyfMjUcWrfT
	tjHOCH1ouXkGMFR6WUaqhqy4SMPHwUEyVPWDcqxABRF62A30fXb5MUakqNgtDujM
	osEYgQ+Hsyhxu/by/8jPeX+GmNw45ckPQQhJy4JmSGJPInEBCvw1oHKJDfrH3E0K
	NeiV2dm9sPz2XmCe2wDVA+W21WxLaDTK2+Uubf5k8VeqtFrlTMaIXUc3WAAkh/kg
	K5Q+FnEZcWX8IDmYGO64CjGBWhxkRmYxD3k1CIhF2djIv+GQ==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durg50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:09:58 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4485c1944e8so2062202fac.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299798; x=1796904598; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=joGqkFyXbLigQKK+QY7U9drK3UmE0GvCWvkFNKBmkG0=;
        b=avyAkuk/6bsMdet4HaOL6glviSk20ejODWEHjpfoR2YVykih1tWroF9IPP0ohzIp5D
         4fbgAxqDy8XoMGyHVN3S4vQyfnG7TLkjuCCpHa1aVs2NSHNxnT9pV9n7pRZD1Iy8lVaf
         TarAp6DbIfv0LJHu6HSv7dmRWtszsrE45IuQtaZ6zxutBAshb9D5LjjU7kx2Gzl3U9hT
         268j64Ljr/cDMqMI7lHjjymG1VxpzxZQl1WOUQdI0zsPDYZe8H3cuqAV3+8GPROOJwyT
         5mCSKD/HIm0uExZ6JGj5Q51cjbyEncaTiMvm28v1O2LYgqXKd96Gu/YZIZ/DBRhCaL8M
         +nsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299798; x=1796904598;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=joGqkFyXbLigQKK+QY7U9drK3UmE0GvCWvkFNKBmkG0=;
        b=FkgKj+yMT/GCUbcwSjr8cnRNJCGlXwSUYD3IZegl1E3XUoSp5+gKaemFMBeA7yEQ9p
         prZzf8YLhr6YwWd8QiQTrcZeDnbWeL3CeLLXQ4wRmVO26kc0ewAv67Tkc9pLt1xzSWVC
         dWP/f3veB7/I3T4n5DFeStWgUhGDBKyLG/+UtP8Er4A61l0iL1HE3EePI947epRtb8Gn
         tJRv8EdaDLaMcPi/N6x7zHuoU6hL/PofhVf1YLkWtwMA+d5135U7xDcaS0ybECoOdyf0
         gBZLVEHolQ+Pf4qj+EpoYC1/bo+pV2Lq0vY5THDXSAqofGO03/OUqu3ssviFS8TWBpSe
         AVRg==
X-Gm-Message-State: APuU4Z+Hy6nnIW2/xEfZjONjNsAe+F263lsjjxANQHY92BZhIFt6/BWF
	QDmNhnN2NCKHu09lUoHy8e+I72lgL8xLRM62G5CTS0OSgNZ/HWkoM+PGTCxrNWRIJvCRt/bsPD9
	4B1jUGal6/KA7KdEjnSKQIZWjdYfSAKy0325785f5eJqBKWlnMOqXmoAUoA3qkS7GMA/ocZ4=
X-Gm-Gg: AZFdTZcEuZQUVHo8o8H2faT7NIQWXrUR4jUHLM+vy4IZGx9eTxhkdLkqfbzDl1ZTrNV
	Verw+CivhriRCcTrTH0nWct1NsjtpwONu3h4WJRrNyIvHK0+QNBIeEGx50LR1N7cNxJGZMyuwpW
	7tCrsmYCh0Arw7iD5lbB1six/4DIGsBxOVcNuD/GDTJc+GdPqN5/Jl8noCzAYx3nyu1FCRMs8MH
	9ZiF6/OzQdtE4VKXFkRVygPRblKKetVAJ7q2byScv6FDMLpRJLTep2RbIfY4MzBRuiHWUPwBZth
	UTbvdigwXh/Yq9X2rYyAVflNzANOXuFMWMkWoZP9heFZN7/oC5UfyRcdkfpVMfE63XNaJf0109c
	MmNnRLVrPttUSmwV/qev31axkuN5h7/jrSBIo6c3Sw4BPpMu2vu+nIjY1UzAxT8zgopapJhKVMX
	NIORHsAMy3bXAGQsxWYdo=
X-Received: by 2002:a05:687c:4d:20b0:4a7:235d:b346 with SMTP id 586e51a60fabf-4e1483aa529mr1443782fac.1.1796299798156;
        Thu, 03 Dec 2026 04:09:58 -0800 (PST)
X-Received: by 2002:a05:687c:4d:20b0:4a7:235d:b346 with SMTP id 586e51a60fabf-4e1483aa529mr1443761fac.1.1796299797772;
        Thu, 03 Dec 2026 04:09:57 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:09:56 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH bluez v3 0/6] tools/test-runner: Add arm64 support with
 QEMU
Date: Thu, 03 Dec 2026 04:09:39 -0800
Message-Id: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAANcEWsC/22OQQ6CMBBFr0K6toQWCuLKexhjyjBIDVBtoVEJd
 7fUDYluJvmT/97MTCwahZYcopkYdMoqPfiQ7iICrRyuSFXtM+EJzxnjnI7mIk2fZxTyQjApoEk
 4I75+N9ioZ1CdSNVN+Cbn79pO1Q1hXDVrsVV21OYVTjoW6r92x2hCMwRoUlFLBHnU1saPSXag+
 z72I9gd3/Jiw/OV97+V+7JhRfWPX5blA5P2ldIAAQAA
X-Change-ID: 20261122-tr_arm64-c6751a5cf021
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: -kHHj_tjtYRrjIgHrmPtBnp3BZjiSuaF
X-Proofpoint-ORIG-GUID: -kHHj_tjtYRrjIgHrmPtBnp3BZjiSuaF
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b115c16 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=rskStZelGiOI5wmsciMA:9 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXyXjjDdUohYJE
 gdicvFAxZUQi3AmJbxGFpGS45So9MormAaxiT2mu2BupZqgX4+9f3M7w0TyFt48hzNFvlGbvC55
 Ep70CIFJdB2LXfEJGS6xwT1jkO7wCv441+MlKWOWy2ObEYJ4ENpcQZUINqKYo7Fwh8qtbDLCFYj
 pV4fYOYYVHxwwx668aQ9+jdejDuFbz88PCwsaKh3IGGaj/wkWiPCth+LCSGVosZ2IFc7imvwrNl
 xfUYBq8DTlGn8oI3nnV9DGpDixprSZ4LDSyytDVOFqEC6NXVrFRkeJmvrpdi6mV03SzJGHb8fx7
 Ft2LarGR7GvoqfT60U/akX8hyaH6sB5v78GPd8InpFRWQdrT+wzTxHhWpKiMiPOZqvhlxI8+ngg
 D028Xf+6y9eFMr9k3Sr8Lx32DftGNg9nBViCqvuTKUz56xsTTCd+nrxde1C98kIcgAYAlmHbx86
 y+kkf89m8u9eT7uhz3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX6+oEnAaI0Uhx
 CnBnp1M/v0zXNf6KB3yjG3tTQJanOScM7LjUdqtwE7xmzZZVz006S7XdVKi5+lUuNbhDXZixvL9
 bET3QDoqF3Pj40W5JIGTioBu0tRPuAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

This series mainly:
- Fixes two bugs
- Adds arm64 support with QEMU
- Fixes two minor issues

---
Changes in v3:
- Drop "Allow suppressing noisy bluetoothd debug output" for now. Will
  send it separately, with an alternative, -d<log_path>, for discussion
- Link to v2: https://patch.msgid.link/20261125-tr_arm64-v2-0-4f02989f17ba@oss.qualcomm.com

Changes in v2:
- Add two test-runner fixes previously sent separately
- Add two minor test-runner fixes
- Document the architecture requirement in doc/test-runner.rst
- Print an error if QEMU fails to start
- Link to v1: https://patch.msgid.link/20261122-tr_arm64-v1-0-4eccf35daeca@oss.qualcomm.com

---
Zijun Hu (6):
      tools/test-runner: Fix TESTHOME parsing for short paths
      tools/test-runner: Fix termination of the emulator
      doc/test-runner: s/CONFIG_BT_HCIBTINTEL_PCIE/CONFIG_BT_INTEL_PCIE/
      tools/test-runner: Add arm64 support with QEMU
      tools/test-runner: Fix snprintf(..., "%s", NULL) with -a
      tools/test-runner: Fix spurious 9p root mount error

 doc/test-runner.rst | 25 ++++++++++++---------
 tools/test-runner.c | 63 +++++++++++++++++++++++++++++++++++++++++------------
 2 files changed, 64 insertions(+), 24 deletions(-)
---
base-commit: 736384fcdc45dc343c8109317510f4e2a31bd7fb
change-id: 20261122-tr_arm64-c6751a5cf021

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

