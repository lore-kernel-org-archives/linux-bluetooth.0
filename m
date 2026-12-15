Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339872;
	b=1hwIpb7lTSPisEPZjuSHZNnZFKXmRgS66vkQ5I7aJudPqSieUTYCAA5xQ0J+626co3QG
	 Pegqz6S1hUQUtW9afGXwdB33sxbg+4U2qam4Xi6sc27c/OA3XxBRWRTah407QnQIEa3aZ
	 exSAFWHO/WFbP8wxoz9bPclDJ6JPAapIsQtJ88QUvpehSm4XusWE1XpiZZwFLrbcg1WEs
	 Z1qoEE18iq3WrDZt8gefx6ageO/Fu45CCWEPk7Yr/R46xHFkomw4B2fhltVr9Zzpqlq+E
	 vcLZ1ht7bLG0xPnQVlkPk3gIVvmfo27VsbUGMCgg5HdJPEpHlq0yyRetXKI5W3WZGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339872;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-KSE-ServerInfo:
	 X-KSE-AntiSpam-Interceptor-Info:X-KSE-AntiSpam-Version:
	 X-KSE-AntiSpam-Status:X-KSE-AntiSpam-Method:X-KSE-AntiSpam-Rate:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-Antiphishing-Info:X-KSE-Antiphishing-ScanningType:
	 X-KSE-Antiphishing-Method:X-KSE-Antiphishing-Bases:
	 X-KSE-Antivirus-Interceptor-Info:X-KSE-Antivirus-Info:
	 X-KSE-Attachment-Filter-Triggered-Rules:
	 X-KSE-Attachment-Filter-Triggered-Filters:
	 X-KSE-BulkMessagesFiltering-Scan-Result;
	bh=sTfzfLnO1Xy2bhu0qOwb7XhYcwBFxiRFe4h4V7zSZeY=;
	b=UzioSu5hPH58aZevnwytLc+5hkUWNI4O93nMCA9bOKJEYs0WQubUReTDkaB/KoH3jnYg
	 cTLTL4otMCX52Y50mzprWo2h5GfE854WTYAADmzaK1E0L+XTogP4nCdMeulhW6LLEWVyq
	 U3t8fFvC7XtQPUymMwYHY5on8f8tU7QHc0G/ZP+PJHfMYOUpuVNmqgtUGW0VNZfTHx7vM
	 KO6Oavd1ZociziPvjQnMdOUf7COjgGWgATg1JmBMJNhiapb8OinBeR77BjBdGCzUHDyWK
	 JS9KArPGNvl0he57CWhVR4DS6/sBaKQRz0AI1CURRVIKDH2iYWJ/z6eezUNMfE8OeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=pass smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FA8606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 13:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omp.ru
Received: from inp1wst087.omp.ru (81.22.207.138) by msexch01.omp.ru
 (10.188.4.12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Tue, 15 Dec
 2026 16:04:24 +0300
From: Kirill Samburskiy <k.samburskiy@omp.ru>
To: <linux-bluetooth@vger.kernel.org>
CC: Kirill Samburskiy <k.samburskiy@omp.ru>
Subject: [PATCH BlueZ 1/1] profiles/audio: Fix build errors when HFP is disabled
Date: Tue, 15 Dec 2026 16:03:44 +0300
Message-ID: <20261215130344.202165-2-k.samburskiy@omp.ru>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215130344.202165-1-k.samburskiy@omp.ru>
References: <20261215130344.202165-1-k.samburskiy@omp.ru>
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
Content-Type: text/plain
X-ClientProxiedBy: msexch01.omp.ru (10.188.4.12) To msexch01.omp.ru
 (10.188.4.12)
X-KSE-ServerInfo: msexch01.omp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/15/2026 12:49:13
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 19
X-KSE-AntiSpam-Info: Lua profiles 208448 [Dec 15 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.29
X-KSE-AntiSpam-Info: Envelope from: k.samburskiy@omp.ru
X-KSE-AntiSpam-Info: LuaCore: 138 0.3.138
 1cb7477389d6c54661f6462440612b22bd165dc4
X-KSE-AntiSpam-Info: {rep_avail}
X-KSE-AntiSpam-Info: {Tracking_uf_ne_domains}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: {SMTP from is not routable}
X-KSE-AntiSpam-Info: {Found in DNSBL: 81.22.207.138 in (user)
 b.barracudacentral.org}
X-KSE-AntiSpam-Info: {Found in DNSBL: 81.22.207.138 in (user)
 dbl.spamhaus.org}
X-KSE-AntiSpam-Info:
	d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;81.22.207.138:7.1.3,7.1.2,7.1.4;127.0.0.199:7.1.2;inp1wst087.omp.ru:7.1.1;github.com:7.1.1;omp.ru:7.1.1
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: ApMailHostAddress: 81.22.207.138
X-KSE-AntiSpam-Info: {DNS response errors}
X-KSE-AntiSpam-Info: Rate: 19
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-AntiSpam-Info: Auth:dmarc=temperror header.from=omp.ru;spf=temperror
 smtp.mailfrom=omp.ru;dkim=none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Heuristic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/15/2026 12:52:00
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/15/2026 11:33:00 AM
X-KSE-Attachment-Filter-Triggered-Rules: Clean
X-KSE-Attachment-Filter-Triggered-Filters: Clean
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit

This fixes build errors that occurred when configuring project with
`--disable-hfp`. The build errors were caused by some code for HFP
support that was not properly guarded by `#ifdef HAVE_HFP`.

Fixes https://github.com/bluez/bluez/issues/3052
---
 profiles/audio/media.c     | 8 ++++++++
 profiles/audio/transport.c | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/profiles/audio/media.c b/profiles/audio/media.c
index f1c8906e4..264748f8a 100644
--- a/profiles/audio/media.c
+++ b/profiles/audio/media.c
@@ -122,7 +122,9 @@ struct media_endpoint {
 #endif
 	struct bt_bap_pac	*pac;
 	struct bt_asha_device	*asha;
+#ifdef HAVE_HFP
 	bool			sco;
+#endif
 	char			*sender;	/* Endpoint DBus bus id */
 	char			*path;		/* Endpoint object path */
 	char			*uuid;		/* Endpoint property UUID */
@@ -238,10 +240,12 @@ static void media_endpoint_destroy(struct media_endpoint *endpoint)
 		endpoint->pac = NULL;
 	}
 
+#ifdef HAVE_HFP
 	if (endpoint->sco) {
 		hfp_hf_sco_remove(endpoint->adapter->btd_adapter, endpoint);
 		endpoint->sco = false;
 	}
+#endif
 
 	g_dbus_remove_watch(btd_get_dbus_connection(), endpoint->watch);
 	g_free(endpoint->capabilities);
@@ -1457,6 +1461,7 @@ static bool endpoint_init_asha(struct media_endpoint *endpoint,
 	return true;
 }
 
+#ifdef HAVE_HFP
 gboolean hfp_hf_set_configuration(struct media_endpoint *endpoint,
 					const char *ep_path,
 					media_endpoint_cb_t cb,
@@ -1529,6 +1534,7 @@ static bool endpoint_init_sco(struct media_endpoint *endpoint,
 
 	return hfp_hf_sco_listen(endpoint->adapter->btd_adapter, endpoint);
 }
+#endif
 
 static bool endpoint_properties_exists(const char *uuid,
 						struct btd_device *dev,
@@ -1659,10 +1665,12 @@ static bool experimental_asha_supported(struct btd_adapter *adapter)
 	return g_dbus_get_flags() & G_DBUS_FLAG_ENABLE_EXPERIMENTAL;
 }
 
+#ifdef HAVE_HFP
 static bool experimental_sco_supported(struct btd_adapter *adapter)
 {
 	return g_dbus_get_flags() & G_DBUS_FLAG_ENABLE_EXPERIMENTAL;
 }
+#endif
 
 static const struct media_endpoint_init {
 	const char *uuid;
diff --git a/profiles/audio/transport.c b/profiles/audio/transport.c
index ef6ad1bac..cec144402 100644
--- a/profiles/audio/transport.c
+++ b/profiles/audio/transport.c
@@ -1833,6 +1833,7 @@ static const GDBusPropertyTable transport_asha_properties[] = {
 };
 #endif /* HAVE_ASHA */
 
+#ifdef HAVE_HFP
 static const GDBusPropertyTable transport_hfp_properties[] = {
 	{ "Device", "o", get_device },
 	{ "Endpoint", "o", get_endpoint, NULL, endpoint_exists },
@@ -1841,6 +1842,7 @@ static const GDBusPropertyTable transport_hfp_properties[] = {
 	{ "State", "s", get_state },
 	{ }
 };
+#endif /* HAVE_HFP */
 
 #ifdef HAVE_A2DP
 static void transport_a2dp_destroy(void *data)
-- 
2.34.1

