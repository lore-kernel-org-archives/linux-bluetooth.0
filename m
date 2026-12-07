Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628995;
	b=eq2L98IpeEWWBusbLEVbAc5oRc50wSn1bdVR7pyE/He/ZIDFoWxODw4iJ9GSBB1Nlg2I
	 mbJyE+M/TqWSO9gnHVejPg5z8U/T5AIDSKOPEpXI8zNYTWrkJKGQB5CaanB7ylrgq+lRe
	 x/xWKQfAqhgnzKA5VmZt+0Vpzojg1pEWi4qcdzy+EeGqDS7XDy58Db9h3Ix7bnL3O+H9A
	 ibwllhGZMdnyseAfD+V7TXex3YSzHotaaRscl83vRYyy2tL2tjV8AbWDH6taIB1Ybj13D
	 GmRhw8xKJ5WqqcAlAJ0xt1kUKHXyJzyNTjWGBkakW8QTDp5Ak0Ys4Xk20Ac2GSyh61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628995;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=29PiRNX9jwaZH/eO5U63tv5RF7bOrDIoBh+ItjxQFGg=;
	b=Mzw6k1u5NO0v6H4XgIqKS1ETv9VKl2cf2mTlqpi1COWMg7k90j/02Lo5RTkKBg/75/5L
	 XbnQtHpqhYKQrmnPFRDUd0OEG7/PJVmOGjqQ7kxaA5jZFjmxZEynyP/qDdEoUjkacL6HJ
	 6n6KYYbpUcoh8KG9h/x6uKioPCOlNMp+Bj2fxRJ2RwkAndZ0vAPO6H2nrmJTokXCGlsKr
	 TnFfBMx3vMqjtXtyiExstfcewNu79RddxCLULLHqr/JwQYo9pjLc8A7hOKxIoBCb1sRBU
	 ZgnhVHdC8u0rlGrdMQNMsHtVcyMA7I/UdbRflEOxOdTle+ND4WivoZiUA/UD/u2aKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sadiqpk.org;
	spf=pass smtp.mailfrom=sadiqpk.org;
	dkim=pass header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b="ZL/hUE0I";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5B1606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 07:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b=ZL/hUE0I
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jjYnX0dfszMm0d;
	Mon, 07 Dec 2026 08:36:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sadiqpk.org; s=MBO0001;
	t=1796628992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=29PiRNX9jwaZH/eO5U63tv5RF7bOrDIoBh+ItjxQFGg=;
	b=ZL/hUE0Idw+NrpdKrE+Lwx/3CpYlmHTZnOc/B+BEkIvx1bqqObGTjRnSaqsG/GhrPUG+WT
	ME0akhvCEvQbFq+jq5W9/ZGpZoezVueP39UFUFNFxYknnQhHK4QIrZvBlq6+tR2cSYh/t7
	1M8meTOA3aUeIsgrpgLXtyU9Br2rhLAqTiFDPI0+0CPDTMeXfoWTtKHcHyAt7HQuFPVM9K
	qGopiQO9fuSDmWKsxkIofaU/ElNVmcOQ0hYTt8WFcoX8GA+e/decQ9aeky2uKmDiLs9lCW
	5aiz6lvzcyK9Z0s7m+3IQMJAR5Zlo80V6W2bjeZVpB6WzIN94mgL9Ai5KL8DNw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of sadiq@sadiqpk.org designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=sadiq@sadiqpk.org
From: Mohammed Sadiq <sadiq@sadiqpk.org>
To: linux-bluetooth@vger.kernel.org
Cc: Mohammed Sadiq <sadiq@sadiqpk.org>
Subject: [PATCH BlueZ 0/2] obexd: Add "IM" filter type
Date: Mon,  7 Dec 2026 13:05:39 +0530
Message-ID: <20261207073541.602504-1-sadiq@sadiqpk.org>
X-Mailer: git-send-email 2.47.3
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
X-Rspamd-Queue-Id: 4jjYnX0dfszMm0d

The code to ignore unknown types is added first instead of the other
way round so that if anyone want, they can cherry pick it to stable
branches with minimal code change.

Mohammed Sadiq (2):
  obexd/map: Ignore unknown "Types" filter values
  obexd/map: Handle "IM" filter type

 obexd/client/map.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.47.3

