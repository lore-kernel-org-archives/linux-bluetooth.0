Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299806;
	b=qZOo5DVO7Mn6/xHoFpiVWKMeSZAFKddr3rxn3PdwQN85p1uGix32XQ6FrGSMJy1zMBQk
	 n9xi3tae7uJpwMMvKgd2MO+PzEWQID6DkOjK3gJaZ83Zc9e/JuKKpm1JiNl4dKFXs3ee5
	 pocnqvdnXMmLCEzsC9Oy1ZUMasgwkiDyLuoBmSIivgnp/zpjVWMNJ3392J0rb7A4rtE3v
	 UhVZ8AE2CGN4GubSDx3ZthuuOao5VvSGYz4VuW98OLW0Ea74AJJATHJmghu2YqHuAtW4X
	 3ImIkE7z/mnmD18Sa84rJZ3wkgZYjFTI+m2M/AB+bv0qOLmJH7wibiUx/D0g/yuoydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rUvLIEZGyA6UX6Mn1kh5h3coeoD/BV7D5iTLN2MHQ+g=;
	b=qrMYJ+Qutu9IMn5EUFE02YtW2Rz3JYkaObUQjgdXcnQ1E26tat8RdOqYJNII6qHFNdhW
	 8j5JPniw5vOXueH+3JC+V0vycd3yax0Vv77EiRliCmL/sxPNzpBwaJCOLSewf29nN7upz
	 HHccEky0wMJ/YJGyBj+tp66WbcFP6UAoSPkEIiuX1/NA9g8aJ//jktSqw+KCXwF1BMEL2
	 MGIkyNVIh4g83YcUKfroJx4mukoziDCw9U7i4ZmrdhiR3wFWjaJVZhNsK7dnA9f5JR2vp
	 LUfdzkaTIpxLTD06Pz+Yr4HCy6A8NY9AJORN/l1OOpi+vn7SmwspHUawTg7Erh6FSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NUMcBiVj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=der7Wksg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308D1606B1F6
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308D1606B1F6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NUMcBiVj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=der7Wksg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGdvk3324099
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUvLIEZGyA6UX6Mn1kh5h3coeoD/BV7D5iTLN2MHQ+g=; b=NUMcBiVjDj3pCSK1
	08FOt18ODTQgKOMYPHfNkAfsdzSEdGljaZeDdUjwhmaPIS3bvg25T/K1XeTS81R+
	mP3i/BzcRBuwmpIjYwOJjwk61nfDFMuFFindqZ+Teczdriy/2Vye3SCbFXXIIUkk
	jbQwghRT71b2KNZdR1j96f+TJU3SCG/6xrviuqroqC/SHXVgCeZP8rF3AuzuukCE
	OhewhnlXZS8FoskNPRD1gocijf4TItCKopnAtj6F/9PmDZzJn+3wvhb72y5y4xwN
	Zs3eIN/Y15wUAW4UKafyyqw6+Nask3UArKgn3rtgxcIj1R0Bw+8xZtyjHyVmamu6
	taKVNA==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79s0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:05 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862bfe16ce1so2007792a34.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299804; x=1796904604; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUvLIEZGyA6UX6Mn1kh5h3coeoD/BV7D5iTLN2MHQ+g=;
        b=der7Wksg12LpN335knmEjhg/GsNKll7tAqZz4pbUzibhpNHYgyZ74rla1zJwWzKQS4
         yBpZ7cnKt/Rt3xjNxMhUnNYcLtZ4i6foriDqquV2tdp4oW4jHzAFVLm3LhHsU/9JWJc4
         3LY3GmGil4Nn0LNmiQbNoFXK3tcMpL64UoT+7S/JOJLrB2b+yWD6oaiH/NhgG8vos7Ql
         MfhfWbj4a+WTzFrLzp3wbMLgrucH0xOpibrETYOoY0UAz4pV77oRLTQzhlONDTthryNa
         aY6kRoHYQ2Kttkm9IrwWMyAbFM3J48S4/+PJhVDnXP/IQLjuYpL7p+43eVQr31m0xzV8
         rQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299804; x=1796904604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUvLIEZGyA6UX6Mn1kh5h3coeoD/BV7D5iTLN2MHQ+g=;
        b=VW2eshQOM/rafLv1MFSJqh8nCsQa2URg62JIRW1OUvObpyIIegLGMXJFN95HwYgyH5
         R9lawMEfB9UIPAn8KrXaa3CIQCmLuImJQs04WDougeGwUIJPSbK2OfN1jHzKIRh8aVvc
         1bzjyydHjjnOPeFsnyq3gTHme43X7yvO5Agf/o8qLmXe5legmohniVjaAWyjfO+xzDgr
         4cKtFUJ2+WaXxKlvxuvy3TqaXVw2/qI7MgwJUJwrYi8usZaQfEU4eqs5YryRZDCf3Qd4
         m6qNI6THzoTCb2/vBeRaRjRUXwIYgLC85DdD5ajpIBdLklN+rbNPsjI/Zdi5uhq/apYb
         vK0w==
X-Gm-Message-State: APuU4Z8g5az8P7Bc0rQ5Smw2z7iJMSsBYWiYa0p1jEfU/7VKWfrSZntW
	trMW4XFgtebUzfZR5r37P2j/WQUBm2RUMjjIcxDoN3HJHRvd7tTn8u9TICri1f0LF1Bm0G45dG5
	uiem24WlnJNVLpKuQzH+gA3SznT3GeivWLOE6M38shicz9t9sg7w19jU3JbLJNH7WOPpUyJ8=
X-Gm-Gg: AZFdTZdzWvQlu6oJZ7OhyQMtvRIe7MsrOvAfXZ/Pa7Zuc7JeuCWvP6X1HwNN04sn8Bd
	MD/rEtx/1civYQhLLzienPoNeT8/kXr8CFXFr+EE2q8mDhztY884l/a31kmjiThlXrwS9DzGm1T
	cGeMt1ZDjmwYRivdiS/rP/VfW0EFdkB6PCqwjnj90LWUweInOkg1KOa4o4m5674JRsfEMkF8Nq/
	L7l1a9zZZVq+2OGyG3CZTF/T2mdw8OyI+bbyY4E5d6zZbOpmOh+ko2MTDifDMZop5ie0xZjYTen
	0itQWew+JASWfU6sXG2iVfxKytELDKmcNfvt90sBGONw49m5weKVn6Q78fSIUy4StGBC2b3LHqN
	1TgaI0jpWZhIQN8+OxfCCZUQjwnQQzOqD9uh1i7O/iAV+ZJ5wsxto3VI8r6Z0xCqyJDFzh0s0U+
	0e/4rxIpUc90LFz4FoSzw=
X-Received: by 2002:a05:6808:f12:b0:4e9:73ce:e2a5 with SMTP id 5614622812f47-57f0d562708mr1668553b6e.6.1796299804392;
        Thu, 03 Dec 2026 04:10:04 -0800 (PST)
X-Received: by 2002:a05:6808:f12:b0:4e9:73ce:e2a5 with SMTP id 5614622812f47-57f0d562708mr1668533b6e.6.1796299804040;
        Thu, 03 Dec 2026 04:10:04 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:02 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:42 -0800
Subject: [PATCH bluez v3 3/6] doc/test-runner:
 s/CONFIG_BT_HCIBTINTEL_PCIE/CONFIG_BT_INTEL_PCIE/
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
Message-Id: <20261203-tr_arm64-v3-3-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX/WZHEXAWNED3
 n+X7ULrZRUrmimSuxZyxAgW5yvfxjNyZGwe5DuzoRO1loJafWMSRvm7Vd5+2gkPqCw2S/dt6kTB
 ejEmEFxAHbY2SQ6BI/FpuGIbMnP4q/vjZzbh+7dkIxl2cIiU/YhAI4qvVmyNyqnV4tbfwUk71nt
 PYG2e0LoFztr8UkrbjuJTaKS/DibHxEv4xJInJCakR+xI3s6lLXaRnsjncgB0QsFnSnjc6AcBSW
 GiayfVZF0WC82RxeTE3vZ4GgGOy8yMOGWy+tk3M7IDVzJuUTtnEhALuZpaAjKwAqTSxK4Nbs5l1
 5YWhdCxkHFUzqQlsGT+xjMzhUEKt6g9keSytI6LIACPDJqEMht9KjU77dWpDsSn0tSQYqqRmgK6
 82L2Yslg+K5yEo56Ci/jREEeV2hrEaodFL22ceg7UrmSp8d70TNlwKKBVcDF6bCjLoDcf7Mu6AI
 iYYyfgYaRJdXl8I9STw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX1j3vuHMgKlQX
 eC53WVz8E4p90xGs5EbEgQ3p2bM6JW/mdhlEmph5i2+5jxLlv2yYH5QTb8GHBSO/Ae4Pe4gao7s
 UawLdeWnadfezz2saE1Vqvfh8uuTvHY=
X-Proofpoint-ORIG-GUID: YXSYPuo9y_eTSf5x1O-2ZtMFMmqX-Ltm
X-Proofpoint-GUID: YXSYPuo9y_eTSf5x1O-2ZtMFMmqX-Ltm
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b115c1d cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=hm5o9tMSPX04P4WYDNwA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

The btintel_pcie driver is enabled by CONFIG_BT_INTEL_PCIE, not
CONFIG_BT_HCIBTINTEL_PCIE, which does not exist.

Also split CONFIG_SERIAL_8250_PCI=yCONFIG_DEBUG_KERNEL=y into two lines.

Assisted-by: Claude:claude-opus-5-5
---
 doc/test-runner.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/test-runner.rst b/doc/test-runner.rst
index 220a2cec1c55..b5876e4f5108 100644
--- a/doc/test-runner.rst
+++ b/doc/test-runner.rst
@@ -190,17 +190,18 @@ option (like the Bluetooth subsystem) can be enabled on top of this.
 	CONFIG_NET_9P=y
 	CONFIG_NET_9P_VIRTIO=y
 
 	CONFIG_9P_FS=y
 	CONFIG_9P_FS_POSIX_ACL=y
 
 	CONFIG_SERIAL_8250=y
 	CONFIG_SERIAL_8250_CONSOLE=y
-	CONFIG_SERIAL_8250_PCI=yCONFIG_DEBUG_KERNEL=y
+	CONFIG_SERIAL_8250_PCI=y
+	CONFIG_DEBUG_KERNEL=y
 	CONFIG_SERIAL_8250_NR_UARTS=4
 
 	CONFIG_TMPFS=y
 	CONFIG_TMPFS_POSIX_ACL=y
 	CONFIG_TMPFS_XATTR=y
 
 	CONFIG_DEVTMPFS=y
 	CONFIG_DEBUG_FS=y
@@ -381,17 +382,17 @@ Running shell with host controller PCIe-passthrough
 
 In addition the above kernel config option the following is required:
 
 .. code-block::
 
 	CONFIG_PCI=y
 	CONFIG_PCI_MSI=y
 	CONFIG_ACPI=y
-	CONFIG_BT_HCIBTINTEL_PCIE=y
+	CONFIG_BT_INTEL_PCIE=y
 
 IOMMU and interrupt remapping, without which vfio-pci fails to allocate
 MSI-X vectors (-ENOSPC):
 
 .. code-block::
 
 	CONFIG_INTEL_IOMMU=y
 	CONFIG_INTEL_IOMMU_DEFAULT_ON=y

-- 
2.34.1

