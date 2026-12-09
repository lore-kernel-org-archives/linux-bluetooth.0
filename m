Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849464;
	b=f4ov/Xbk4vC5UFQ8daDsbnLPRQEPZBnbzOCCFIiR6KgVEiJaEMOq77zzDEE6g6NGF+k6
	 tMm+oANmPXucRgpkGLI6cdIXG2lryMo58WBtDNQNljEOG2e+NsiJTnauFVmonIZVXcF+o
	 XlHC9yWwr69I1Tfy2MnrQlmqnQcqLFR3DhhQRZTnUhFoT7G5oxaLUnw9CJIhpCRY4SFOi
	 f8I80JVhue7wA6F3uDN26ipqDUR1wdSdshdOrm697XHiahfriiiVKn1bo3XDCTqlJS6x/
	 5adw0c2gZ8Vu9eWzu7ENk2WV++WZieKTzPUNUELdNTm7mBOuVFJ2fzDy6JNTPSw3lVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
	b=0tbZHbkQH2R81ah6sfE8AJK8gs23jmv1WOWSBnGr36x4QuCo/QIIbzEmmwnywEBKc2yz
	 D9myMLNeEWse6RFUD7DAWsnP87R73Nlyof8yF6ZFcUBi8Rb8GmE78dhtqcMfGNAz3/X7t
	 tJahwYjfsi8l86Oay9H4R4vSFzfUSqqXrP7RiS4bPzu45LfwGQLSsAgoW8AilZr6fM/Qi
	 cZ+877888XCL9hvQn9EOGx6YfJGV1G9CthViYRuPt8iNS9YkLMAd1yyGDbPXIrTmNTX7m
	 Lp+aFfr93hwMFY43vPwDRQbhHAE4Id0sOAvG71SsKYAgnGLoOULKInmOeFsBy3/6/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/SI96f3";
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0C6606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/SI96f3
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db2031924dso737376137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849463; x=1797454263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=W/SI96f3561Z9tPiMRKN1TkwAg7cf47Hvb1bqawOuOCCrTZQsZxeUxNDEBRvaViHgQ
         7khR/klggP0W5pTfdOp0xpBSvP66rv6UkfpdFEJrHx3aRIaKMDeMK5C8KjjXU7d7ZH6S
         Zs0JOVvwfUidpPqAzMP69A4zYNz7BeTVQk2NsLlKhkJGyhGMLxg5ZRreKYx/vEX1p62v
         mjgjYDSM0NLs+TZpyNWSBhUsB6MxQFtEGWTFvLoxpNRiC7EkH6bKac8KtHhDtZ+OmcPp
         O2N/iHVO10cVPslOiQL/wUI0cX0bt7B6IlKLqRxCSqwevPBMbIIJnH4bZMyay5oKhyit
         isfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849463; x=1797454263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=ZOvJz7xGhAcCCLscMVomEaUHrsTSREhkBqZOie2g1WmVtNAfuQJITRKa1ThioLOyoq
         5KbV6/3/zPkrggcBm+2IYNHcCrejc+BiMCFLvBCgv0U5axiKdMg0u6Luq/T33ZqknuCg
         nl9MOTPImTMzO9NdfoW5cmdnIBWDAuBvB+6BN2pDCD04F0VCz9UxRplNBiir5cBmLVyd
         uoNkQvAEMMIa9Jr5l65g0c/Btxvz/lPJRjOrC75XSrC5ZTr+PCuCcrL/tqMuL5T3vFUK
         v/Q5oI0mSmGuLzKEEq3hzIlYpK+peFpKeDciplSKf4xqWR3k9VJADKrfYucB5ITtLXpd
         sKYg==
X-Gm-Message-State: AB4q+uHV+Wxk+bvLdeVf2xSrjSkFRCMA/fSkiTppBCG4dLl8xYswd/re
	62DsGIb2rR3VwfQ+zWAhXq+pM7fvZuKU1Fk+YP1c3urok6lLYQgH7gbm/JBE5A==
X-Gm-Gg: AZFdTZe/xcGWM5BRb/s85WjJOjaSNBiQeQawugD89ZoYcRk5+PGZoHc/3o6gMkrlo2A
	ZneLFQFvXyxN+cRClnmVqHSVATlT5GMhAWNYqP59cz6qQ7VonC1FgOrO7gjmY3SAQUQnJ4z+T1W
	iySLH/yVvSINHHzzImvJzf5EtGpMM464/GZhXwOrOIfMiBKsDogHsZRj0Yk/WXuAsqkZUnslvfe
	jKytw0KSkwoND1tSVOFGhN02J0gcIBhg5QfWERDvrPLwZ6p1/dM2/NRjh1on31R6LMRLHbHca0H
	2ZJT5jOVHAOetRKOXDL9TewvfKBdhgsIVo/S5smwQMTpNekQyI8CmLUg4pnc1x34GVlAfw2XoUc
	pJLprgp7AyQnWCOde48SoaFe2j4gJN7mZBSFAtPDOnBnpiMopr6KgF5eBVrdg7pJ6O4fvMYGQal
	JGrvlwiZk3XvdmITDDFEFIdf2R+IQd9hl6QwF6dL6N4wGSBZr8wTAXlPTcGfSZ4vOcGpWjkdnNL
	+ys7QdMRCUspuQSTVWrCs7fZCESOGEiFYHkfhMa/Mdtoxz5LCHHNZlqmbqG6+4GVOfa+Xa9pRwR
	VzMAz1/aan2OgaNFyI7ne3IkL81YDWtndsS7DEQhNs/8Ws4A/kIAS9rYs2wNVBAkVI4b5nw+4uU
	TnPOq1K1kKXHOFXuqc/pqSIHF471YO+o8LNXGVahWQmdf28K6nt2r+WM=
X-Received: by 2002:a05:6102:5093:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db48ad531amr1953487137.3.1796849462834;
        Wed, 09 Dec 2026 12:51:02 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.51.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:51:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 15/17] doc/functional-bap: Document unicast with HID test case
Date: Wed,  9 Dec 2026 15:50:35 -0500
Message-ID: <20261209205037.3312681-16-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe streaming to an acceptor while the initiator scans for, pairs
with and receives reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 52 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 7d3bef9532a1..b355a12d38a0 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -212,6 +212,58 @@ test_bap_unicast_disconnect_initiator
 
 :Expected: As for test_bap_unicast_disconnect_acceptor.
 
+UNICAST WITH HID
+================
+
+Three hosts: an initiator streaming to an acceptor, as in `UNICAST`_,
+while it also scans for and pairs with a HoG keyboard, as in
+**functional-hog(7)**:
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator, HID host    | --------------> | acceptor               |
+	| bap-source-lc3.bt      |  CIS 0, CIS 1   | bap-sink-lc3.bt        |
+	|                        | ==============> |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2                  |
+	|                        |   GATT (HIDS)   | HID device             |
+	|                        | <============== | hog-device.bt          |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> data flows towards
+
+host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
+the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
+
+test_bap_unicast_hog
+--------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports, as in test_bap_unicast_transport_acquire.
+	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
+	   while streaming.
+	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	5. host2: notify the keyboard reports of test_hog[no-sci].
+	6. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Application registered`` on host2.
+	3. ``Pairing successful`` and ``ServicesResolved: yes``.
+	4. ``Notify started``.
+	5. Each report is notified to the initiator, in order.
+	6. Both transports are still ``State: active``.
+
+:Notes: Checks scanning, connecting a second device and HID traffic
+	run alongside an established CIS stream without disturbing it.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

