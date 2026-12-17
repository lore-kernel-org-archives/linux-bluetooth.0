Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517595;
	b=Bfd5nxzB6V2xaEDg5RIpPz1xv8qc5/FIgpwXoaxG0jc7Mp9AcwJ44kxj5GOt3iOvDNEg
	 VkGWA4so3uSMhsAIxxSq89rxbssEhGXbrl3Iuv+llj1680ZkjtqfmrwVCDgTs0Xt6wCpl
	 AmA3ciErfODEN6K7lCElAjWu+xBm3+3wXBCzAtS2RP9ylaEpjgLzr/hHQdxmGlrXhjv4m
	 Z0I+0EquPap+Ft899NUE0RrY8yBmWN6vAF8RoKOffneABmPV2ZR1m+3SgMI8c2tPFR7tQ
	 V2NKJKdWld8QhI14n1rXxWmd5BJEYAdtvUEZz8GxOoVCdJEMLRdqZ7MPUzXLedM8gcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
	b=ZQnaKhISgEY/u1NVo9Z6HyOl18qNM67oEynpGkjcDx8wNphrSFvfCt69rfDfBTRIlHyV
	 JVXvAyoOqPLsSHK1mdzxTVw1jVIumNHbXqiGXK/tXnqx0uOZNYs0ymQy2CMIx3dkD0N1N
	 akHUppNxQsEcX6wsVxWdXAUbdK/97U+8qE6DZwn5uAFZUYOShyMPYVNO4MDnQ2/c+pNa1
	 8t32qCmeR/IERCuJK/8U9Dg3V6pj3FTLG32CDNiBjbV6jBSX48A1LwTutwiSx2JunDhHA
	 IsCW39TqldEyfpKrgPjqKVsBzNGZE6DHfMn6dZN1XHCmoPRMe5o1EmHJkC1f8g5mWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oApYzuwg;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661E606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7661E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oApYzuwg
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso319851a91.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 06:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517595; x=1798122395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
        b=oApYzuwggcKkxN2AYSacmPXfyo+vkSlhHIY5zJtSAPEe0e0OtnPV8vJSUwjvAqU2E2
         DtLHk94wmBt8TDMbOsD2uf+FFwaCg1QxLfw71ijJ3gLqIc9CyeOJySE8ekQBtMkBrTYj
         gSDWfGGbe9/Oyas5//Qrr2QvNhFEVocA8GW1zw5s4+F8R7andpKtiaKPu+KyCFZwK4Tp
         5gObLFA6WDC8LjVV6FKyEMre0USmOXGvU4oNkjwk050lsUoQmxO5xv8CzMugLIz1eMUB
         MZ1EnMs3GDHXw4SjitxVD3QPIhYD3YTBOERRglGwwqGWB/JQhgtRne/m71dWska8i4gC
         t2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517595; x=1798122395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
        b=D2RzvjG7VDM65BP+sDE5HTrmUoEColv4tKl3Tz/VzkcgQzvq4phzUi9EqKhNb8VbqO
         fhaycb4M9z3Jg87XIyHUUUXt0eGkqEmwOeESkPKd9nN9FjTgxq3R6RJasH/RXgOhi268
         eLE02XSe7Rh2+FIUqZDLiNF0p5ngiOstdXo/i1bVDTvMWOPqRFqjmU7ZzmsA+lwpRKqi
         rwqGLdTKrcXPIsYzyQTc1Lp2HT6lE3g+UY76Bm17zlmInBemCe+d+27dzRW42PaKxyv+
         5vGxaXFUf1rq/y2/dfOviEO84Dw0RTVRR/jNrAFbdZSOcooGQ5cbP+BPyvMzx4E379lY
         8IZA==
X-Forwarded-Encrypted: i=1; AL+hErET0yqtli8YzMZZCBW0jTmI0XVVNdubC0/EOeW41RLGmwAyIQo4MrYp8lDEqeyhuMz8wpuNrXxSaOM+tSMMDgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLT+YLgRZzHCdSi0ibUTS594ScQm8z0iw7xRDuezjQCBxEFsT+
	N9DcM5sFgoZ25n/fT5NMGaQ6Xk2N2fPteXrBTXbV1y3pJl3c4SBXVXN3raRR01hwuLk=
X-Gm-Gg: AZFdTZcLAu0GWMgbLMec5s21Fe+kxVp5GlX/2pYQIGT13hZEU+UujQ8HbysN92yJB9L
	sdC8igJql/QMiBT4m26l4T9Ahj1XQRnPco9Jgv4p93WXAc6iRDt9bfv6v2kJ5GldY8xt5e+y4az
	S4ak0vYK3525cJUEWd31IX+rKdSR+5AMkpchN/K9nyWtJjpNbcM5idpMZ2Zl1UeRMR+ajZz89bZ
	FJOwWN96o3ct/SfzvSWMnFRSIAPZ4Q8sXINTXjxXZA3dH4yGYBdYYOBA8Kt27LQw8aJYxRlif38
	4q4LQeKvJyJ7VQvA9kxD8M9xUoedHlNMzzuQoJJD0D9OddYxREumyD75bZhDvGguSDUg7jXkEho
	fK+42Plma8gKJ16rnAHfFU1kSXj+zNDXTKW3Mm8VltoYlUGJtXSI8IvgwB1iAg0AnY/WTWdlsG9
	/CbgzRuPrAeYapDXKO1GET35nCyGb6+J9R2hrtVEKwZ+J6LWx8PoTKbuOfBHRjAszs9ysxALoob
	BUFPM3lHZd+2lptEYsilNEiG5TppE6MAUUtKkV25gjG4CF9YA50mm8n67q8ALUTYkvh8Tc/korr
	H5rN63JZ+/i2exvEFnmReF+6jpcuRY4IhpQG79OtNu+VIt1oGIy55VlvzobEA9GGy067KaIUfCg
	kK0jOGeM+7IlZrv9X/bddh0wTWeoZmRlpMUmzXB/mSX4PXQsQ2NLO/ytYTSXKlX9C5F7o
X-Received: by 2002:a17:90b:35c2:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b96fe842e7mr1497821a91.3.1797517594595;
        Thu, 17 Dec 2026 06:26:34 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: hci_serdev: fix RX teardown race and init/unwind order
Date: Thu, 17 Dec 2026 22:26:27 +0800
Message-Id: <20261217142629.2183686-1-shunsheng1218@gmail.com>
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

Hi Marcel, Luiz,

While checking hci_serdev teardown against hci_ldisc, I ran into two
remaining lifecycle issues:

Patch 1/2 takes hu->proto_lock for read in hci_uart_receive_buf() so RX
callbacks don't race with protocol close and hdev teardown while the
serdev port is still open, matching hci_uart_tty_receive().

Patch 2/2 allocates and initializes hu->hdev and the work items before
opening the serdev port and protocol (some protocol ->open() callbacks
such as bcm_open() and aml_open() already pass hu->hdev to bt_dev_*()),
delays setting HCI_UART_PROTO_READY until setup succeeds, and mirrors
hci_uart_unregister_device() on the err_register unwind path.

Both patches were tested in QEMU with KASAN, lockdep, and DEBUG_OBJECTS
using a virtual serdev controller (no physical BT UART hardware tested;
used AI assistance while auditing the code).

Yaohan Li (2):
  Bluetooth: hci_serdev: serialize receive callbacks with protocol
    teardown
  Bluetooth: hci_serdev: initialize HCI state before publishing protocol
    readiness

 drivers/bluetooth/hci_serdev.c | 52 +++++++++++++++++++++-------------
 1 file changed, 32 insertions(+), 20 deletions(-)

-- 
2.34.1

