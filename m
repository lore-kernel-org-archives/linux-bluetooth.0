Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339867;
	b=Qf21MtEoa5QHKtUqrsGXZ6zR/18iLn95OGkFRpBJ+ylCnfOnWTeNOrnd53pZ3n6QqqXg
	 arMtBHUoxmE57P9eCBwQYXLS31XYZ6QRjuijg6H/3nT4KKivQ5cKhCv4dpf3S0E7nOnGK
	 9M9F6xmkyponTSbZAX1Ff8OPWrtQFA6E3oJCj7im1t7gPFfGb1a6yYzSapd33/ozQMJwZ
	 8dIqqwZ8qDNu1l2vHd/kwwh6AQMPhNTF9M54C8EegH+UFxh/RUO9tW+jadgyBcuIREr+4
	 QGJWF0/2oLBuxvukkWGwBBvLqNJGcATDdAoKpIipiMsq97o1pebUAqsPDXrqwgb8oXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339867;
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
	bh=6LfDh19sObTyY9a1mfjYEoMT9wwTOgMNnXdDnn36eoA=;
	b=Iewv3MrT8kA/bhL7kAn7yQayOPzdCK417ZrfpbcTVoUcaQQyfMIf/PKyiHomCQNdefoL
	 t7buFmozntipCbUGqmLb2ldEVgmYTVWDMNXGRihkuv24jKNFCAvfYnnsDczKaRl/7JPO8
	 P7PKaO9zxjv52tqPz2ez+oDdh6F7chZCo2eaPvF7NmLZj6UG4f7KxK6+l9FMHgoFEj0e2
	 tboZwWZx3onvorTYGi+yrPkmJYd34sfWYfbq2dDtEi/bMNGp+gh6TNtNhrO1EvRV3F16D
	 yOlqQybkGZs+XeGjC2OzLCrHlUnegPYl5C2iK6Rf9bWeZXySOTIbnyuSpnvqoe/VD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=pass smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5422D606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 13:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5422D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omp.ru
Received: from inp1wst087.omp.ru (81.22.207.138) by msexch01.omp.ru
 (10.188.4.12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Tue, 15 Dec
 2026 16:04:08 +0300
From: Kirill Samburskiy <k.samburskiy@omp.ru>
To: <linux-bluetooth@vger.kernel.org>
CC: Kirill Samburskiy <k.samburskiy@omp.ru>
Subject: [PATCH BlueZ 0/1] Fix BlueZ build with HFP-HF support disabled
Date: Tue, 15 Dec 2026 16:03:43 +0300
Message-ID: <20261215130344.202165-1-k.samburskiy@omp.ru>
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
X-KSE-AntiSpam-Info: {diag_burst_silent}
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

See github issue for details:
https://github.com/bluez/bluez/issues/3052

Kirill Samburskiy (1):
  profiles/audio: Fix build errors when HFP is disabled

 profiles/audio/media.c     | 8 ++++++++
 profiles/audio/transport.c | 2 ++
 2 files changed, 10 insertions(+)

-- 
2.34.1

