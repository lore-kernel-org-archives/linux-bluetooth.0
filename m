Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014340;
	b=pcSl33uktjXF9lcDLvymeMseqSOCwu5Zf/4n1a/uhytM8S4D6WmNaTZ8vTEalxNaLqak
	 mqPUyeOZ5zQH7pNkV1g94A5svVo8BDhe4iVsN2uJ4wTNUwtpkPWwSVGUFk3V4s7sXZ4ge
	 D6Fp5P9nV1XoWHHctaCivHIynWEUgbhNg62U4ESpTOzYmsn+bcKfm/a00jDjhjgxlIs2p
	 oRuWnRWxSbCeEsi6YgIvjf6slh3G2Ut1nxcuuLZMLP0x3bwfZ7w9yQLodRkhM24uIToHp
	 S92bz9J4nMu6CDi8Emd3uv1hOciFJJxGfFsK3PqTPo4M32dX0PJai2Y9TgTtE6cn/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014340;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:In-Reply-To:References:
	 From:Date:Subject:To:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=79rzEzVqIFV0L/RExKZZMyPe/xEroPRO6zJwuM7pW4s=;
	b=LmCAj2rb8T1CnU7d0jVd41m5K+WDPMsELbwiYGd155PLB2UWu9dvr/n+YuNh9YHHy3H1
	 C4efb/1L2kDzPFV5Fylh0yJnDByon/Dp1n6cIELUMTmdJrne3F6/GjGT6IprsHaczWlIQ
	 1WFTicDIDWdziFUanMmK3zM/b9bFKlJag7+Vk12AKcUt0FkhFQVLl48jG1PaKBv/+Dsr8
	 bZnWDRzhohPOtGRZaTA9WHC7I+wGqBbxN6v/HW9Vr3R7bRHhc+aIn72+UDPdqP9G1z3p/
	 Bl3JjhyNjeH6v7kR3M7pvFbEs0GAhbm1ww3cFCBbuIZwVHh50TSyMyq6JePGzp9pvow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=EYFE1qSy;
	arc=none smtp.remote-ip=57.103.77.224
Received: from outbound.st.icloud.com (st-2003b-snip4-3.eps.apple.com [57.103.77.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8383606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8383606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=EYFE1qSy
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-10 (Postfix) with ESMTPS id 97328180108B
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:57 +0000 (UTC)
X-ICL-RepId: 01a26666-b755-7100-9cea-e937925bfe9a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1797014338; x=1828550338; bh=79rzEzVqIFV0L/RExKZZMyPe/xEroPRO6zJwuM7pW4s=; h=Message-ID:From:Date:Subject:To:x-icloud-hme; b=EYFE1qSy8VJRGnW98MPBGEGtBfIZHeHqCraPOk+WYgSc1nCqCX23gMqE4Dr266a8yS5ILHzLThcqkYuQ2GK6fTbTCgyV/0dg9cIRcnZt3/Vbw4TYSNNz9G462pjX/MNvhhpT0GW8ga8QQuuxvcmWmHu0c3CqsQPIbXgDHAXupfOxFwN8PUChNDcQuzCOM9xBKHtrIjvV1yaN+0dq0y7glmeq9ijMfJm50JtxFogJP9H1SziStQGqNK4vAqza7A2k18JICfQ7Wdsk0wBX2eCaJ46A4X0RRxOCrs4KRxs2Pawu+ceBbmEbwMeDjFWfvJSJNnvPtmefGyjAMMjwoMK8PA==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-10 (Postfix) with ESMTPSA id 813DE1805E98
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:56 +0000 (UTC)
Message-ID: <7c7e8c52ad93f5de946574b9d660e83527314f4a.1797012617.git.soy@txemaleon.com>
In-Reply-To: <cover.1797012617.git.soy@txemaleon.com>
References: <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
	<cover.1797012617.git.soy@txemaleon.com>
From: =?UTF-8?q?Txema=20Le=C3=B3n?= <soy@txemaleon.com>
Date: Thu, 10 Dec 2026 22:25:32 +0100
Subject: [PATCH BlueZ v3 1/2] avrcp: Complete the pending role on session loss
To: linux-bluetooth@vger.kernel.org
X-Proofpoint-GUID: LYRi1RaKOLEXiGAg1kqKHDXZG8Ivq4Iq
X-Authority-Info-Out: v=2.4 cv=G/WJgNk5 c=1 sm=1 tr=0 ts=6b1c4341
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=_Rz6fQ0WGzhFMRq6gyht:22
 a=NEAV23lmAAAA:8 a=Y1zJjU646_bEhfXunMQA:9
X-Proofpoint-ORIG-GUID: LYRi1RaKOLEXiGAg1kqKHDXZG8Ivq4Iq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX3f3IPNqMARpQ
 Hqgd9oSg551LY0c8nBDs3HJVtspMxnNtWHzfuWhbMbj9PcZyfthwHsCpiV3Bcu0cYFNdbEU+EAH
 oGqeRy1xWu5GWaaXiWZZEL+CCgf5dxAmNSLzcce2ew4A8XAr2O/qUrwqXUzdiU17StW98/huvc2
 WVJ2kUIJaY8dxPt4WUko9zBtLfd8xB1qWurnqsyfAal7JBXrTqzm/CGMwxC8A4hGSYgc/ziYBal
 l7pfJ/O9lyrm0x8fqsja5PnjqDF9cslgMWu8kwr3DRb9nPhqN1XS3a+g9ttf/DqloLfVxl9jJYE
 Ep8nCg9tMhu76nNhdHgILC4GeZiLMldgVDXphBA8FXWEWbJrhEQkULUuou3Vec=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXyHI9U52pbel3
 Ybj4XtaHL4Nj80Ady2oxlhIJZwEPeJX4W3dx9/vvINZ//TI1eLG8cReThRTAUeXFqABhDBFdlCm
 c+zxVwuWmO4unElPEtpCC+VX0p6qP4M=
X-JNJ: AAAAAAAB2ApriTaZzzLOKfvgWNbUg+Ru1+Fh7JMXO49uuRowZKSQHfs6+IuICcfyOMQdtV
 dk+H7aGwcqze0fnal+h4WCn2Rz4+pP1VtHNpjyqqLSAicMNnSTEBRvu/OSpNMBr/SEmnzZ
 QqThBpqtWLkGKyPP7Rkd4EWldrhVL9owEW0ux9f11I01+xL8bDRiZz/sdxidEwYuKEnk7T
 A8ziOUElViwWrnzpDs4Vonbk0QA5s4KDGrtIIvtxCyeJ4Uyymss49swLiElXKdLMCTC0gl
 F7YKJKMCSSTrYe/d9C07uMzDUe4cNphyCmIBGnKK6clBQOkcjWWAKak9gy9B0ZqvM6XGkh
 hFVuk5k7jnbWCMsGLR1jJ3LPlXVapDbX9alLJ3DAI1OxYb8O0X574rAW79nL5ufgusRpe7
 DgqZqIQzAv7kWct1WUtuGs87K1YzfT6Os4XaAHjfmV7n78Beme2z70ZeSavn4rLG6/BoIj
 EtXhK+G20BtXBsnMMKKs2PvgmVFwCvbs7q7Su2Zr1m5guzol7R89JL6Ej6kqwUUmaTz0w+
 g/A35C7QsaCH6VMHiJ1LhfaH+hcqhW25G0KCo8QMiXNADXWchNwDKy9QqAte508zwsiNLY
 q3MhBR49R9IEjUfQXf/cKgMMlH9EHFx/0DF3vYPQC96n7gwPBokeFUW3u4S5bMTYt0p1I1
 fHvOsu0bvRABUivBQld2g4VDHgkkJ6ZwKxXE4s+GwLkOcQez+Yz7JVpsTktOEvY8dK7NzD
 Z2qNOBNDhO3a1wUH40vBXv7PxKItKtDc//ty6ip4QzVBBS3xYaNE62z1vCsh7eXXZubrxN
 L5TyAiA8hPpCwAnci57zUh5keDiF0P9AHXPAX0568XS5Pv60qOvRiSJQUagoGWjP7MpuqH
 Mo2d75TCV+6lB/gsmel2D/o4AKYB9uMiFQhfPv/tyBcTSb3Px9gYBJUWIdiDUBjZ3R+zMO
 cNXYtXmOtCtEuv3GPJH0wKBz/NTeD+/0zSPSeysV1JSVpcbtR88Vc8RiAPkAinZmJffcYi
 NdQLe6Uq9sALjbWIJ6qdZshk9/rr5enCVGGFK9O8AiqWmSXLJeaHiUAor3lEgzW3lg/pem
 ASkwe1QVqCMGSKLbyJoqqF3rq80mZ792zR/BtCdKVuyf9q51yWtO3P6AxG5L7+k/geyhA3
 dH496UMYyOcjYbOZktA9HAadS6UfK53eKCn11Oqa6j7QN5h90wyG9muCrasDZPWDU+X6Sc
 nQJ3VpCMKQ==
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list

Losing AVCTP after registering the control handler but before SDP
completes can leave a role connecting and its ConnectProfile request
pending. Complete each role according to its service state so the
caller receives the connection error and can reconnect.

Fixes: 2048cc6a2737 ("avrcp: Defer init until service discovery completes")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 profiles/audio/avrcp.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 8e60ca670..f7b5f9ff3 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -4505,6 +4505,17 @@ static void target_destroy(struct avrcp *session)
 	g_free(target);
 }
 
+static void session_disconnect_service(struct btd_service *service, int err)
+{
+	if (!service)
+		return;
+
+	if (btd_service_get_state(service) == BTD_SERVICE_STATE_CONNECTING)
+		btd_service_connecting_complete(service, err);
+	else
+		btd_service_disconnecting_complete(service, 0);
+}
+
 static void session_destroy(struct avrcp *session, int err)
 {
 	struct avrcp_server *server = session->server;
@@ -4519,20 +4530,9 @@ static void session_destroy(struct avrcp *session, int err)
 						session->svc_complete_id);
 
 	service = btd_device_get_service(session->dev, AVRCP_TARGET_UUID);
-	if (service != NULL) {
-		if (session->control_id == 0)
-			btd_service_connecting_complete(service, err);
-		else
-			btd_service_disconnecting_complete(service, 0);
-	}
-
+	session_disconnect_service(service, err);
 	service = btd_device_get_service(session->dev, AVRCP_REMOTE_UUID);
-	if (service != NULL) {
-		if (session->control_id == 0)
-			btd_service_connecting_complete(service, err);
-		else
-			btd_service_disconnecting_complete(service, 0);
-	}
+	session_disconnect_service(service, err);
 
 	if (session->browsing_timer > 0)
 		timeout_remove(session->browsing_timer);
-- 
2.56.1
