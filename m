Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075870;
	b=YQmQsNAS/hLuI7GiK+l7lurXW/Fv8TQS6YygHDSjbO/kQu2Mq4mpePzmVJj1gjGR9UTB
	 t73qZV1WQrcWJksoqKuSpLCnh3gRkYqnM85duFD2Lu2rSL8a3bx7Y6qRYj70LXknp3N3X
	 SSMGA8GuNulM5f1SLr9RWLMIy8shYrf0lrelCqfBSSD0Y6n9AGELO7IZTsAuACG8CruV2
	 9vHmSSsS4WL2hiFEVk8xZtgGWYHObW4w3cVSzxyIxrrBgkm5y1DcVhbWVRIcqsMsH5Ypa
	 pFMZJgkBWsC1DR1b9KrYhWVmVIbjCxX59AbA0OkDX8gqRNqTm+BHMbmxKajtToPgS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075870;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=TfKpEL/sV+9yOqRKirIBtmFHbzrpKtNouXEj3io4Fsw=;
	b=fCFeLXbPU3C7pRogFdc0/OdwmSRu5AyjqKLmZce3JWNfk8WkYGzF9hSR44jOQBW8dCGX
	 i1pNvzxg5mkHch0Po7DgjNvyiXH9TukqcAV6bmlMfE2jO5IVseyr1XTLH28nEvFtBSvmm
	 JeYMiFeekw+CSXuQXdRCdnhez26hH8GIjBGAHFi6FiGlpsWqzN2qAcc4ZIIIHSrdtZpAl
	 EWBPVQCugCA6eDVMD0w0zDI9w2XLOK1DyuV0j9hZJu5fw93CfYxcjkVY8TqTaMUvxIfJh
	 j7OIuC3NundEmIDpT/jlWofobu3SN7NRzCfcTBi3OiYmAoL4dzq9G+b85QNqJUcwfNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=vHA3PaDQ;
	arc=none smtp.remote-ip=57.103.88.77
Received: from outbound.ci.icloud.com (ci-2007h-snip4-4.eps.apple.com [57.103.88.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDEC606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=vHA3PaDQ
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-4 (Postfix) with ESMTPS id 7C67C1800216
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:07 +0000 (UTC)
X-ICL-RepId: 01a2a5ac-610e-79ee-90d0-5490422305a5
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1798075869; x=1829611869; bh=TfKpEL/sV+9yOqRKirIBtmFHbzrpKtNouXEj3io4Fsw=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=vHA3PaDQGh6ExIwoAiVRegkZARn+t2hBWM1+w7a0tyRd8+IfRxUN45VchXDE6RtHkCwGRYJ+MMegA7oEWMXJNzMcunu6SwkDTImesFOE/DDpF7K5NACUSZoh8zfX8wJ8CXXWxAG3lqTs3fpw4EujYA8HFzdcek0hKt4K1Wq3iWHJtweT4SP1KneLiTdeFCaaijfLuXIE8ivOwPB065x2RzGt2LyC5VXeL53Bx8fDT14La5k8OEF9k/p/84LLVtwt8xswwkblGFKWYaicKA3+HaEWbBIvG49C23Qqpxt3sYm9lVSF52JZJ5ES9hi6Nba9rJ7FN0s0VnBn2Zi7xJP5Zw==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-4 (Postfix) with ESMTPSA id 75F4718001E6
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:06 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Subject:
 [PATCH BlueZ v4 1/3] avrcp: Complete pending connections on session loss
Date: Thu, 24 Dec 2026 02:30:43 +0100
Message-ID:
 <179807584231.3673799.13354916749663154525.bluez-v4-1@txemaleon.com>
In-Reply-To:
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
References:
 <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
 <cover.1797012617.git.soy@txemaleon.com>
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Info-Out: v=2.4 cv=JvRkP84C c=1 sm=1 tr=0 ts=6b2c75db
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=CDQGe5fn93Z7WzS2Hg05:22 a=NEAV23lmAAAA:8 a=CXRxZXGQZloJV1Qx_6EA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qsVZza_8tfl5vEQWKIx4-mhszYfMEMgU
X-Proofpoint-GUID: qsVZza_8tfl5vEQWKIx4-mhszYfMEMgU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfXyECkEvf1v584
 DgNJeU8FFak4Uug500fB5jLFoXdlJVdHm1vvQB9KwGWXYUtdVZWO5ZPQwbyLdSBsuaYD0c4Ppgs
 wk5W49ECpusWkvrCWVGzanZRAcb38RM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX/ONjRDstjF/s
 FWM8BrJ43uCgsQ3x+fQFovtzuhlkJ4UuqbcEozRwemd/JyFfZX5oG8jLzY5fLOMh8kaL0I4CNNU
 zhzFeSyaxPt/9ku7F0xgPx7rcZFj56cxG8pVK4IAvmfJTX7awX0I+0PiSBJ9FzMpi13KTnwsDdt
 Sbscj3T3zHRtjNtgZsDWbrpSuOVoXLnBdL5wqnKD/QmDbnnzHUqPkACYrPT0FoSTPsewLXinGVS
 NNIit50fmj6X4X8UgKtWKSIX5CVGZvvyDV5Pd/Tx5YqJeY9w+y73oTxM+U+FiopiZA+U8kC4CMR
 R3vYsYIhPGSWCvk2RxX6rHQWurz0Imz3dhrJor2IWIvbgknTpYOxzPYipbzOvM=
X-JNJ: AAAAAAABxvPLD1dXGc+FezVFRkGuoeiZnqn0wwrPs3WvGfo0A0YTHSHLlCinvzaU/zQtDs
 P6X2Qti4X8c9Od18fWEP5ZXkvplcqSnO8V0zze2+UiUP5HhIEcDFeJpk+LBQcUx5PJY//n
 Fn6M67GTYMj/LRbZDjJbxqcI51MOrEsNHxGYg0+fEplW7plh5d0+V2doyzZzrOB+XjlMm+
 E33rBEceE5yWady0zhbfw+oNjGlFnO0tDdG3GurM6Yv7jYMmbv6mVr1s5NBiKGGzwokjxG
 YdlrdFwUEi5KgwgShcRpKXInGtJIfmIaiAf8cd1UknzQ1UeC6O5aiLGdch8G7pmXACcNp/
 ClDC2WHJedN872RuSdWbmYCc88GejEyFdaT/lcstCv2sKcnOX2MfXgBVpKSmzdwGLnNWHl
 c+tDGZvZTYwSmcliRtxvZilKTxYxXDqyG7Fe2M3nYJc04SQzSzNvy9fHyIpO7sapjHpiPc
 n3mM3wOwjdu/FNzf+yCi789k0xEf0w8KuBksNWiP+mqXtgoxW35vw2aXtz5ypxRPNmH7ne
 M2QGTg0pkBwBXabWHmLpQM4cdGWyYhpCv6lPmjWZHJfvJuNrT8QiEHIvKNtThyMdiXRmM3
 caHS6JeQIxf7HuNGmLr+Mqh0OXMqwhp8JHelzjCMgalzNV9WL0P3K3lqXA38qllsyREsF8
 Ftw70f0BLyTqxcLA5dOumY4qqjSDh5w1H19cLMFv89vY1BrLdaPKL1NZhirq94GQ4LsruR
 kS+UYQE5WNju2+v+enmKmfrr4WWhH4b3d09HXyNJh7EENxQF+Q2n2fx4oUaKlYSXfX/ZGX
 tZANuJxh70I3CRf2mALR7DG4QDvDViFvKWHPUIvZ06ufV7cXp0SZrpLgBlMdJDW3XYwdxB
 ND0/9kx9Y5+UgYtbE8Id9s/hKApnnh8t0KKOz/7PV0YDYSMKsAfKI/rG1lOgNDTDKKDxqB
 1fNwl/p+EYa6yyl5hVo648VldI0VRGWGqUPi9fdSIoTmcp5gUJDNNkT+2KYrs2x1v6Wjgb
 U3r2GYpC9DCIJuqLXcNxjsqLl4nytpkmwbZky7LD7wRjjDqwZr59vxgGW6PJA+B7ZjqD39
 fFc25V+HIW7HX2f+jPHu6KbwxsBL32F80D7gLoRuVH9cUfa4mbTbO4E7J7ZuyHU3XZeZDz
 rMpyfP6aCimKMjhSCi+VO6Un/hHedM5ymSniHuAnMa3ULuu7dV8z3Ke5Iyjt21oexjBCpD
 tA3v7klLTr0m/sK656N5/mjSH0yHkxiO+yzzkbhG+Q==

AVCTP can go away after registering the control handler but before
SDP completes. Checking the handler ID then leaves ConnectProfile
waiting for a reply. Complete each role according to its service
state so a pending caller gets the connection error.

Fixes: 2048cc6a2737 ("avrcp: Defer init until service discovery completes")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 profiles/audio/avrcp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 4ccd1f784..632ab8b77 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -4579,7 +4579,8 @@ static void session_destroy(struct avrcp *session, int err)
 
 	service = btd_device_get_service(session->dev, AVRCP_TARGET_UUID);
 	if (service != NULL) {
-		if (session->control_id == 0)
+		if (btd_service_get_state(service) ==
+					BTD_SERVICE_STATE_CONNECTING)
 			btd_service_connecting_complete(service, err);
 		else
 			btd_service_disconnecting_complete(service, 0);
@@ -4587,7 +4588,8 @@ static void session_destroy(struct avrcp *session, int err)
 
 	service = btd_device_get_service(session->dev, AVRCP_REMOTE_UUID);
 	if (service != NULL) {
-		if (session->control_id == 0)
+		if (btd_service_get_state(service) ==
+					BTD_SERVICE_STATE_CONNECTING)
 			btd_service_connecting_complete(service, err);
 		else
 			btd_service_disconnecting_complete(service, 0);
