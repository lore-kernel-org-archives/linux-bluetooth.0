Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.71.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938525;
	b=OurZOED0lBwLjPzo4UGOQ61ynPIc63aJcIzdXkBbOwCA/GuiQffj5KwsEPDP1SujG32U
	 r0fleMMFGm+MdxVaOFyBw6POd3IAy2Mpiw1jUg75rLoudqsHLCGVSIlb8gzuM54ZnHelf
	 jEYi46u1IK3wTF0JfzjyH+ExSJzbrrW44bAm9uOJussm62uSCqVi1rHtI3XQ6JR4IyORw
	 lvaPeUfagYNv0zIxaAZ5asIHmYOhnkSzH+xwYepuvqbkjFBFA6sg2fJmeL+G7fgBAq5vZ
	 szE6fsfjMR9EJzay1PUNKJu4zDOItbtAr9126XvPTMofNDowtRpQApjfKERO0UETWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938525;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=w0UL1eNvwgmEp5UYxKXsoCOwV7dQuof009iY393vtQs=;
	b=1vPcPQehktqfx782HWSnugRJPHCnROdBvqS2lInfbbmYt5eAt2e7ZWMCmKpkueaz1yki
	 3OV9KDjCuz7AcSuwokK5vQN1uOIXjT2Es/dhbv6ZckRxLpuu0zNLUNLfxOqCW1L9PcjtU
	 I0wXb2+IpS0UuEEYbQLQjSLgIyofRS7FIchYz5J7//7ArA+13vzdd0bPXQ375UJjKTm60
	 tu6z65eD4jN1lJkGZ4T9mB9Fzk7IVAjBEmobq3Ck5xm8v/PIcB67KguG1GYyoSB7SY/i5
	 IGXit3R9+Iv+Ko3OMDQDwb4ceWEQNJwQEDslLAucG8eB7Qs4MKPDyQYQzeGO+KjuoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=MZsiVLE5;
	arc=none smtp.remote-ip=57.103.71.103
Received: from outbound.mr.icloud.com (mr-2005d-snip4-11.eps.apple.com [57.103.71.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75A5606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=MZsiVLE5
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 0270E1800280
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:23 +0000 (UTC)
X-ICL-RepId: 01a261e1-e54e-7757-8652-98a79abdee3e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1796938524; x=1828474524; bh=w0UL1eNvwgmEp5UYxKXsoCOwV7dQuof009iY393vtQs=; h=From:To:Date:Message-ID:Subject:Content-Type:MIME-Version:x-icloud-hme; b=MZsiVLE59BmGdTzaHQQi4H6ULkRlvx8YgnaXDD7LD23bZwK/T5PmrU8k47XMD451MB6JI7zXvTVTbIvdF5aDz2Vngr0hGV7v+dhrCwFfslLbEGXfJksdejaNRWDscYzXTIilhTxVSXMQC+S2HAGRzy8c0EjO84RZTLcTE15VIqtEovOD9tGGhKg6K+MNraoPDgDTn1N4csPimnWv55cG2cYD8JZ5prFm7B7b9AkVfthdWlrcr+30XBeuiKuaMt6/05zkzEfhqH5Q0z+lrsIAtswyQZcBC8FOSSGmzEhEbOiP0hnhfSc9wNCWPasr9+nIGEF+8X6YjBHKkI7NLXLxqw==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 5C26118001A8
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:23 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Date: Thu, 10 Dec 2026 22:26:09 +0100
Message-ID: <179693796998.103668.13800494501613056742@txemaleon.com>
In-Reply-To:
 <179693796998.103668.8190438110822071053.bluez-2994-v2@txemaleon.com>
References: <179674800936.182670.2319384010175244351@txemaleon.com>
 <179693796998.103668.8190438110822071053.bluez-2994-v2@txemaleon.com>
Subject: [PATCH BlueZ v2 1/2] avrcp: Complete the pending role on session loss
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: 7vfNGyc1xV0iY7lSZDNPRhGqfucLDxmH
X-Authority-Info-Out: v=2.4 cv=G/WJgNk5 c=1 sm=1 tr=0 ts=6b1b1b1c
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=_Rz6fQ0WGzhFMRq6gyht:22 a=NEAV23lmAAAA:8 a=Y1zJjU646_bEhfXunMQA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 7vfNGyc1xV0iY7lSZDNPRhGqfucLDxmH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfXwoozwAWUTpmM
 PR1ljXddK78mlPTtiHk0f2UjSAyJ7TV/DUW614DdXNp83vBvYbOZhAMR0C7Z+keFt77xcjMyEtF
 dUEe/GcKp+hHNJ2fcQCBKOx8ImjeAxx0J7zvMrvpvYwS32NFR33RPpi+PbO/CanOXfkafAJtFOB
 uasPqmibbPPrijMe63G9xIA12AGh/V8agPoBfF70rQtILD7eI3AHmPsvU6cIImqNlD7ZcUtzNHM
 KaDKaYTT2sMwjJv0T8LZfl3klp1AThTeKfTU8Frn5bADDehl+gl4nVXDo+fl2znaRErrdj5rwXy
 B80iKmOf1Kw0CrFQ+d+vzpzSOzoDEeWLR3uBHbsCXRD/B6GjurUrcA9gJkYyFA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfX7Gglnf5CWplN
 8Tcy/NedJLlYSTqRAa2KzVeKseFhTSZ68UbtIJ/if9tXQfFni++5nytVev17gXEA54ZidXPKYXT
 p1NrSHAdWIh9w6pKbM7ODXEOl6XVRWs=
X-JNJ: AAAAAAABKPcbC7biYbqgt2qMoV7sUwJVAt7O4uEFeDiy15ez2VEKwukF5lhtKNIwcBoiWX
 EpycRx9vKbfufh2AM2uFOUk8KhGELyNb0QXPAOa0DyXcO9Wuqe8FVkdTQqkmpcqEyRJ8mf
 17MLzxrAhhXvSoPezQIpvHlSJKCIADDdZd8xNjxt0FWoXAYpLVhwNmutG3Q8uhJpRHs1UJ
 jqxONjq3FVYmnhZZ7QH0hok3kDajKRkvtFKYAg3CZM+LTydy4R8Ttc3gv7grcNK4bXt98g
 QqlNJk/PvyobxWjXBAT/AuvbiK6JbIilY1TuPHy2zLszq/C3Az55kwyMvhQ00AsxyiAheh
 F0M3bxW2vdvRKWgEoUCU5DQ4MeSiYrEF8+2RVhFtx0ikMwuHpCkznATZZ5biBqr4IkYgBu
 1KpAYQWGXNdn9yaL38LZR1aUUatjColyEiVYQNq/nkJdH0mXnbTxg0Di96r+qu+tgCd0h7
 k0nQKUv7vLmEGDy/Vdb6tQvRLJWOJmf9E8O1IgDmiYaLlM+c/qcz7Dj29gZhfwsTPwixZm
 fKLA1qKTqTELwRazFlmTLh7vvt5kEL1OlNDC0NJOvtKO6X82wWvPhMaYKmqVolBxECMvbX
 PYEuXMbLrpPVsMbcWm82oIQCzdfwt6nnFdLoBsmQy2/BcVkrfV1ukK5k6PZHddXVS6rA8Q
 mWehExFAQHDtoKqHirPvylh560rgEmvckmeNJvE3i8efw3TdcfE8zy9djJw6sq1XLipXT6
 IbynY0AaPe64lwE9tvp5lPdAprgLeeNtBqFOVldbBMG9mvWEiBGwGZmGyTuJDPnfdJoJ/B
 /9IutNrMGEEqV+eoZtypU+ZInrPOxYickDXbnhaqfJI0z1iHvsPWVPhSjav0+9kLMk5+ly
 JXyyzae7NaJvdhjjW1Gsj3Mxv2JB2EXwFinuKwi/N1oTCmYlwUplT2IfuKkVSFQt448UTq
 DJDI2scgLNixz5yFEv/B/2lUu0pHwReDVr5o8BTWb6a4sU6+QlyVpfNJ0xJIIzTmbN7fR3
 FpaA11yBVvvbOwy6pgXeG5Z38D6HMVOkqppSmyYad0mEb2LxmIIps0xr48YRaBFcDc8Z/D
 6FdHOVDEWmlRQ0PNbcYOFUBPuyRmwcwZ1SgNeLT/gZ5SSyZUttEmrw38S0ywWTpvzjn8C7
 nIns14ZtRdu4HZ9fnUEAhqVSXY9BSbCagxBtPSesMrn9Z4uaSusw4wnBtG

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
index 8e60ca6..f7b5f9f 100644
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
