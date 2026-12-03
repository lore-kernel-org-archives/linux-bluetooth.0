Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299813;
	b=NjkN+yisO4cgg17j8PEh7Zuz4ZfKqWY7u/JVmLpvnMdLL32qavFGL85gxCfxU6rExsDJ
	 xCAuFtlZuYZg1KJJoIKw+gcxJ11V5Ozu9Cqs/irVnHhKM5fRjsb+N8Ud8liCSB/Q7FKIR
	 9cuLkDJYbiE15D0mltYynrW6jc1R+V3L2vD3DKLfxnomLCcR4Q/9VZs3XbaXLQxTxCx9X
	 alpTeonYjq4gu/TO83XLXMCZ44VmTLjV4Ztd4QKpAgbdZqDXGnpiPZP3sKq50bctskIOO
	 ePWs4g90xv/tUQ6BBQYj66n99t6Zi6b70f6TmAxebi3/47SJfld/duwq91eGPvdJeow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j0jVE1if2I+hKeGi0/CeMLQ2rDw/O0yPVwTorgxrrZM=;
	b=GBbh4uD7HoPZeWBuJZ5hk2VXOn5MVWsOGAa++/YvtsfR1NAPzmjIUrp4qvTt9Pf1w+XO
	 cy9VTVRXg8zRjW0/nI9sEnE+ByoR0pmuA++2hW6UT+iXrWHJJmPDAU0DPnaw7hSP5ptAD
	 zGccarfcuL+MyM092HLQhiseva1KX4W1OmaetbzagLxlzxRDhYDjxeoS26HXmze0kotZe
	 bwUpuhUFaN5e0WoOFQYGV6UJZm6Ibkt8tp1zdoiehO4cY17tW7hx8o6POdPMfuspIX37K
	 IfA4D5tzSKjaAelkWJJitZpREQM5Z4jX/Gp7UxrFNlTuVcnJMeflA3WMEoWAJcwoWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eEZn0S3m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRvQrtk7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EAE606D17A
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86EAE606D17A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eEZn0S3m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRvQrtk7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHC4B1091142
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0jVE1if2I+hKeGi0/CeMLQ2rDw/O0yPVwTorgxrrZM=; b=eEZn0S3mbO/Q2O6H
	WL7nT0HftEKE7j5P7SEv/LBU2yyi6bqW+64Cl2no+CRjMGvAyHmyS2V0YA0N2NWq
	lRUosJrC5gOVnSptEVpekZgVzRbufKkwmB//KgCuHcepIMWDKfdThL8a1Th2BiZt
	gPS1/NG78mr0iqOfuPNXvcsrJydhT6U5Z6DPJ5xP3MbBblMoQ0bBks7A7DTnxF46
	/fD9CnpRTfsm2E/dOt2sQ9VP24rYf5Z1JNpSAbf9rLbwFYS/xj8zc8n8EhDs1vXV
	qdX02VcfjUBZNt9bIvQxu+fLtw0uMnlYxGWzhM8TDtcOWonL3K5kYLMWuUbfXYAf
	lXUPaw==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdte34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:11 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ad62d600beso2129870fac.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299811; x=1796904611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0jVE1if2I+hKeGi0/CeMLQ2rDw/O0yPVwTorgxrrZM=;
        b=eRvQrtk7jIkoH90olokcGFlxfAtyShGoLVRYLSYr7Y7uTvplCaIPyFcBz8TAgTMNgy
         mXqNx/YDZwQJILjfruudWe4SmUX03AdGtioMim9qzTvJyDHtSY82nJCBqueLxVikY4/g
         4ZM/FKTEoYQ7H1NPJ0DHBT0v3erBhK+LS0HOmDD2fGVW9Nm5xgJ4iNibMkjnkKzyO3xK
         oAhkMXRdJE13hxlByVAGfnsAwLR6UW4jYX9wY2b4aj40xkxoLTbMCZJyUzzGmWwrL94t
         W6w+U5MgjrUtLMPT1Pq5ZYzbisPUW1R4nvjX6r6Nn1aNnyygA2mrHD5MqiOhBS6BmH7s
         hADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299811; x=1796904611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0jVE1if2I+hKeGi0/CeMLQ2rDw/O0yPVwTorgxrrZM=;
        b=1d4Y+GGDz/8ZtVwPIGuzdbTQi04sq+jIiTzY7AaAZMTjeLkfpJwT1wmxZCc6z3MKKY
         BjwjnNWaIvknZLLXR1xrJBDKXdM/t0CjG/rEoSdiqNW+r1T/zxg4iQd081AQM4kTu1n5
         0zCRQ+T/zFUGWRxQyy9MGeTrMNDVpS06GmCwthkreVekb7IQt4oJVagK8U+Wa5wJdqDt
         iGbOipCHw+ZDZRiRbz++xeGHMeM56l471Rh93+T4nMkI7o4vGBNk89jWxJTOpazMAHyr
         rMr+1K2eTG6Xoy/siMPYEUISm5WJUDV9mYSLK5ShjqyoMXbt/C9iIfz9NOz2U1tXwOsj
         wSsQ==
X-Gm-Message-State: APuU4Z8vG1McIG+2CADxmZgZKp9udgRRlPzj+t2gm0Jb+Orh7fNlXdsH
	OaDfJfDKVXrFX3/w8E9AMDRRDUeNn7r3L9UvMxYUlDWeRheBiy53RGgxjHyV+z5Cw8jUh+sjm+I
	ILwZqY48gbh9GEM4jddhOvGulR/crhjSRHXtFCxw5SCA6geqca05vB0JuBDyFack5MIXXiAo=
X-Gm-Gg: AZFdTZfsb5m76+1zt1S2xl3R6cUMRNoBBWCElWfueSjnddcsz0FrP6gE4KlpUTxeeKM
	ixFqI6UuB2pDILP/jqHF88HEpTg1FG1rxAsdpcUI1rsC4k8vY4e8I1fc4deevpecvWBLFrgVU0Z
	XJXPWKDRtm9XXkVkHE9cJh4f5/UoisdAHUCnocu8Ef6l394yZ29UvuIiq/3SSqcTQNNBd2dDIJa
	TxUlPZ0WHc57mOXG97vkpHndtT6QzKfyZChCOyBKdUUyiVkWmXLQyiHNUcGpedW0wpNIukgmK11
	/suUUONlLTnyGg4r4+cPLGZ/gyBxEmbNIHfhdgsSjdRiQIenlnHRpkzrVcdPSvPY05talCW9WNv
	MdqPrCaEZ6CQGKGsi6lcFMOkLkcdOl+MZG9Zb5+dt2qQzAvIaIi9uSY+qHFDszwZLDSylWs6D+a
	femhpbyCrvHqp6XKb7MJs=
X-Received: by 2002:a05:687c:4298:10b0:46f:5b3c:90f1 with SMTP id 586e51a60fabf-4e14de5bd06mr1186133fac.3.1796299810680;
        Thu, 03 Dec 2026 04:10:10 -0800 (PST)
X-Received: by 2002:a05:687c:4298:10b0:46f:5b3c:90f1 with SMTP id 586e51a60fabf-4e14de5bd06mr1186106fac.3.1796299810232;
        Thu, 03 Dec 2026 04:10:10 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:09 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:45 -0800
Subject: [PATCH bluez v3 6/6] tools/test-runner: Fix spurious 9p root mount
 error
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
Message-Id: <20261203-tr_arm64-v3-6-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: _B41QnlMJ4Cb9PYcWOgmQDOacMstFZFc
X-Proofpoint-GUID: _B41QnlMJ4Cb9PYcWOgmQDOacMstFZFc
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115c23 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UY4DqTd7ld3HWO6ePAIA:9 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX8S8vNdZHAKpv
 CMdVy2wUlwLHn5o+LZt0vqDIWfbW75vu9TUcdVxYGKs4vbziHOcVdZGSmOFaXqjAItEW60RMb0G
 UFuYPpyPPxYS5rVbi5g4esJU2VGTKh8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX9pkvuZLaw1XP
 SvbcsoBuCPL3ZYwmcC+dkJiJqfl2djcFodh/AQjpS163hFgIUPqldpww3g0FYO/HZGVvLh0y48O
 9foUWSGCpfNz0QMOdCQ7J0tnogm7PUfzuy0N1jTkdiWzOCpETpBdMduC8kCWv6cwV2z6trBkogt
 oCDjFp8TGYRrT4qLNFMXcEp6pBpn7OLm+AdJB7b9ng7Bhg/myvqDqLq0f7nfw/qBBMyVUkgIaMq
 wGpqBuHf0iRHkzFZm0vRRe5JRmu2wNhcCb5jqOvd2qZ9VfA5864SAnLv6w8nHssuRg3Y9JVCH0Y
 J5gKiWwnq/CPbVcsRpijc4XBPfspRrfEj12CEcpoMY2+s8yzf5IX+s1PHCphMkl3fbRTqx57mO1
 v2Jkir5DtxMDB7II6u9Pn5nsPYoRQgXdeL3WqDCt5nuD1jEFQXHYViah+v9l/cuu5JjxtoNLDM1
 BIylDwQuC0yeEpPeF+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

Booting with the 9p root logs a spurious error:

  9p: Bad value for 'source'
  VFS: Mounted root (9p filesystem) readonly on device 0:25.

Without root=, the kernel first mounts the 9p root with an empty source,
which is rejected, then retries with "/dev/root", which happens to match
the mount_tag.

Fix by passing root=/dev/root, as already done for virtio-fs and UML.

Assisted-by: Claude:claude-opus-5-5
---
 doc/test-runner.rst | 2 +-
 tools/test-runner.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/test-runner.rst b/doc/test-runner.rst
index 35dee021d8a0..7ffcff72a2a5 100644
--- a/doc/test-runner.rst
+++ b/doc/test-runner.rst
@@ -79,17 +79,17 @@ available, a ``virtiofsd`` process is started alongside QEMU and exports
     -numa    node,memdev=mem0
     -append  "... rootfstype=virtiofs root=/dev/root ..."
 
 Since vhost-user requires the guest memory to be shareable, the machine
 memory is backed by a memfd object.  Otherwise, the fallback is 9p::
 
     -fsdev local,id=fsdev-root,path=/,readonly=on,security_model=none
     -device virtio-9p-pci,fsdev=fsdev-root,mount_tag=/dev/root
-    -append "... rootfstype=9p rootflags=trans=virtio,version=9p2000.u ..."
+    -append "... rootfstype=9p root=/dev/root rootflags=trans=virtio,version=9p2000.u ..."
 
 9p passthrough is noticeably more CPU intensive, so virtio-fs is used by
 default whenever possible.
 
 Either way the kernel command line also carries the launcher settings::
 
     -append "... init=<test-runner> TESTHOME=<cwd> TESTARGS='<command>' ..."
 
diff --git a/tools/test-runner.c b/tools/test-runner.c
index 2b84e36300d4..1af9fa700d81 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -943,17 +943,17 @@ static int start_qemu(void)
 					"testargs\n");
 			return EXIT_FAILURE;
 		}
 
 		pos += n;
 	}
 
 	if (!virtiofsd)
-		fscmdline = "rootfstype=9p "
+		fscmdline = "rootfstype=9p root=/dev/root "
 				"rootflags=trans=virtio,version=9p2000.u";
 	else
 		fscmdline = "rootfstype=virtiofs root=/dev/root";
 
 #if defined(__aarch64__)
 	earlycon = "earlycon";
 	noacpi = "";
 #else

-- 
2.34.1

