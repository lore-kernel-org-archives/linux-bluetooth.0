Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607168;
	b=Nk273JJ4i5r0yv2yAuMegCDt96VupbdXII30CPRuim6GHrQPZwk/nNLpC9VrYteAlcS1
	 hxw1oJL/wR9XhBO6lKn5JBCujdwptX8SJc9kXdJc3EnMjwW1vkyKB2fuSKNGRUNQ1dg4W
	 fLbYCk0SpoO6CnuBqkGPZ7R3dn/Y6onD9Jy+kTcO3wtqiWpJcW0xV06rnRaKytwfKOsf9
	 S7Wn40dgwekcUFQQzdC57sw6GxTlv1IiRsD90yNTzkOnQgIKFO05oVqMTXanMohfPoaBN
	 R+47OMCjtSzZlWu2spSevbPMjYCe3lZcAoDk3Nd0G0rYBRFh21CpEUNn1am157VAJZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607168;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-KSE-ServerInfo:X-KSE-AntiSpam-Interceptor-Info:
	 X-KSE-AntiSpam-Version:X-KSE-AntiSpam-Status:X-KSE-AntiSpam-Method:
	 X-KSE-AntiSpam-Rate:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-Antiphishing-Info:
	 X-KSE-Antiphishing-ScanningType:X-KSE-Antiphishing-Method:
	 X-KSE-Antiphishing-Bases:X-KSE-Antivirus-Interceptor-Info:
	 X-KSE-Antivirus-Info:X-KSE-Attachment-Filter-Triggered-Rules:
	 X-KSE-Attachment-Filter-Triggered-Filters:
	 X-KSE-BulkMessagesFiltering-Scan-Result;
	bh=+h2TJxpXlt7L82blSWx5wBaZs8h4B5EiXlGbE0E5RLs=;
	b=iqRZxBlqvY5OyXJ+P4rt9PaOjPociiQRuRNw+Dzm9meEkIN54ZVxZmIZl3ShLGuLusdQ
	 qdqol1UGQl8h7NS9JpYSmvcBOEowzUhdn/zKB3l5DTd/9RMSqdSyTROgWuGg+enELn7Am
	 bVzyzvM53MoRO5RsvjAiDuyK73nuyhYJqeYqyM5JCR0nq80AsmNciP9jYmEln5F1+QN+9
	 i0QzzHeiQ6brfUwkfYCHYeKsbn521/8yTfQOQDljGbTG67h4FzxCZS+wgwMQz84GfPU3j
	 HRzGpdXBAx8Hrrd7skMwTWSnzGdl9gYMwSa0HRI2+Qn5f1CYfE1pPGc09hDZXMS7I3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=pass smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65846606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 15:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65846606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omp.ru
Received: from inp1wst087.omp.ru (81.22.207.138) by msexch01.omp.ru
 (10.188.4.12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Fri, 18 Dec
 2026 18:19:04 +0300
From: Kirill Samburskiy <k.samburskiy@omp.ru>
To: <linux-bluetooth@vger.kernel.org>
CC: Kirill Samburskiy <k.samburskiy@omp.ru>
Subject: [PATCH BlueZ] profiles/audio: Add missing null checks
Date: Fri, 18 Dec 2026 18:18:36 +0300
Message-ID: <20261218151836.1289207-1-k.samburskiy@omp.ru>
X-Mailer: git-send-email 2.34.1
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
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/18/2026 15:06:38
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 19
X-KSE-AntiSpam-Info: Lua profiles 208579 [Dec 18 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.29
X-KSE-AntiSpam-Info: Envelope from: k.samburskiy@omp.ru
X-KSE-AntiSpam-Info: LuaCore: 139 0.3.139
 774ac3deb691ec43dc651ed21a61d7679e3f8555
X-KSE-AntiSpam-Info: {rep_avail}
X-KSE-AntiSpam-Info: {diag_burst_silent}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: {SMTP from is not routable}
X-KSE-AntiSpam-Info: {Found in DNSBL: 81.22.207.138 in (user)
 b.barracudacentral.org}
X-KSE-AntiSpam-Info: {Found in DNSBL: 81.22.207.138 in (user)
 dbl.spamhaus.org}
X-KSE-AntiSpam-Info:
	d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;81.22.207.138:7.1.2,7.1.4,7.1.3;omp.ru:7.1.1;inp1wst087.omp.ru:7.1.1
X-KSE-AntiSpam-Info: {Tracking_test_seen_urls_domains_negative}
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
X-KSE-Antiphishing-Bases: 12/18/2026 15:08:00
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/18/2026 12:54:00 PM
X-KSE-Attachment-Filter-Triggered-Rules: Clean
X-KSE-Attachment-Filter-Triggered-Filters: Clean
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit

setup_create_io can be called with setup == NULL from bap_state
function, and setup_create_bcast_io does not handle the case when
setup is NULL. Only call setup_create_bcast_io with setup != NULL.

Values returned by find_transport_by_bap_stream are always checked for
nullity in transport.c. Add missing check to transport_desynchronize.

Found by Linux Verification Center (linuxtesting.org) with SVACE.
---
 profiles/audio/bap.c       | 5 +++++
 profiles/audio/transport.c | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/profiles/audio/bap.c b/profiles/audio/bap.c
index 361917c83..b0e2c2cd1 100644
--- a/profiles/audio/bap.c
+++ b/profiles/audio/bap.c
@@ -3217,6 +3217,11 @@ static void setup_create_io(struct bap_data *data, struct bap_setup *setup,
 		setup_create_ucast_io(data, setup, stream, defer);
 		break;
 	case BT_BAP_STREAM_TYPE_BCAST:
+		if (!setup) {
+			error("setup_create_bcast_io failed");
+			return;
+		}
+
 		setup_create_bcast_io(data, setup, stream, defer);
 		break;
 	}
diff --git a/profiles/audio/transport.c b/profiles/audio/transport.c
index cec144402..8d55e6a23 100644
--- a/profiles/audio/transport.c
+++ b/profiles/audio/transport.c
@@ -1585,6 +1585,9 @@ static void transport_desynchronize(void *data, void *user_data)
 	struct bap_transport *bap;
 
 	transport = find_transport_by_bap_stream(link);
+	if (!transport)
+		return;
+
 	bap = transport->data;
 	bap->desync = desync;
 	g_dbus_emit_property_changed(btd_get_dbus_connection(), transport->path,
-- 
2.34.1

