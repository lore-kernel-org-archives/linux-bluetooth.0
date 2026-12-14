Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269613;
	b=2OWJQZOM+E7mOqdPxenb5SVQ0jypGmf9ZhEOSbKn8thb9oAl1pIjkvjKsO3FBl6TBvmS
	 EqFmmY0IROagh5JO/ALrUWCYJcQbujEJ5OTLkjW7MUFQp/39H2Y6Iu3ipHhavf8NJcz6x
	 DXKKSDL5KjGBNFIOb/haySGPv6Gp7zfXF5vCXreNe6dLayTmzxS42jteNHBEtDr/Yrb57
	 Xi0gp9d2THTpT1qi5KHplYDL6LLByK2iQCoHO1tsx+jjadj6U+qazaR+k3QTcuFveKXZF
	 a1vUKlWFusu+sDGiLN6jgYJrFl5fdnCNWSOru4ehUDDhRsATHnKvHEUvkz8ZAAuLHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pcVsK1hoHSOaIXlyDgKX1pmigSrcxlmkkyuA6l3ahno=;
	b=rUEpPCD71KHOLNM9tKoGTct9/Vor4+UQ9tn0lZDe8UGJBY0A8/IXRptZTGAJuwCM8ptG
	 t3IM3Mhrz/vk6Zcf3Kid0uofiF5txTJFw8IKXEfiRxGpYjT4aKqfapVzbml0xsPB/MwqB
	 7dd6UJ9xorUEEFYLyNVcnqt+QjvIITA1gn6PrZKLWAV+nIU0vijXHyka6eiBBuSKWoCiC
	 LSNtHI5CWVSr1nZBkJxPue0NmQV3myEzLwi1f4ggQcu/U8jjveTZMJcIim4pzHEhuI5wA
	 +KLwof2id8cUadHlSHjG6ZPIsM7db74PdFjnPRZ7aoWbk37iTl+Yctc4UMgo3cuFVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtKKGrQG;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4BE606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtKKGrQG
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7cc53938a8fso2212991137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269612; x=1797874412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pcVsK1hoHSOaIXlyDgKX1pmigSrcxlmkkyuA6l3ahno=;
        b=AtKKGrQGITHQ7WsxkXbscIeNSZD4sN+GItI8vBbNULYwXZjI/zsalyI0DyK0SNiCw5
         entK+cLQ5EWUF9lvRMLp0V0ehz4Ci+/+MfAefaHHkIuyRX2ha1JgOEk/RVIPm5FWwbPx
         HAMtcRMvhvDeKT72FzicWyDipo4FJBKmbvV0vXjeIxlLrQRWJCELCgqbFocxfzqk2XVq
         en99d83WrR8oIUGZYzvTbiJRHrQwLL4HwrSyrZh4jDCtispSr3r/K1u+QJcwm1PRvu1Y
         EOuydil22E7SkEy1RDhSQuLV3Um6bPml+zeumwSToJB9Z8yhLHRUBSFLkNEh/kSkARh4
         xoHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269612; x=1797874412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pcVsK1hoHSOaIXlyDgKX1pmigSrcxlmkkyuA6l3ahno=;
        b=RjQ+OxmopmymFMQNnCuwbB3Ab7a8w32sWqmWApvIx/SFOFuFe+7j9kM5CmGZfsh4Fx
         hHrxWAgrsei4AseHKxi1JlxzNt9QXdfAjjaf9PmJVXUAfgokNZsV4bSpDVQLKr76Ztx5
         lrgQbL8vJSUjieg7yGF5Il/OdaYSkXczKpb7hNS1tAHe/luQG93bspJntGrvjnjWq2aU
         PFi9yf3txQRtcXRighJm3Xfw1XqUDlfYvEHTdRLoPD2E979BKD++jia4LyEIq9bFHHdv
         TXcPZfRabeLbFcakkQ9kGTD8lxAZCs8o004+m4G/Ktb73mM7J5zLmcngcsxr4JwfmwC1
         AWig==
X-Gm-Message-State: AB4q+uHTP1ZGzkCLahnNup5yvQhyzGHVJTAmokmOoPz07Ben9KD8HonS
	06ch8TDiayQSSIvfAjwGExRVqyusE9Wk5kPxN1TGgmGPu5hFYqCkOWnhAV6xwhp7
X-Gm-Gg: AZFdTZdWPN9EZ5BHKvTIW+LClUmSOeLRPgeBG5dGPm/zpQLBttcL3++T7kWdVe1kf2W
	/ojLcAEMfxyTABVkAtMU9E/cXxGLTJ4u9b8xT69P45EVw7zLapp5emXRs5DbeIcOnN6Ehcd3AfE
	UJevfr1jnCkSCoHb6cFzp08HgW7QNQo/je+mQnHi09JkC8QxpZTaoSgHIi6+6X1FHlmQlpSAY5l
	55gHWvedO2me7MOsA38k3PEvIX6VyqKmMl6V1KBl3ZbJE5YWJD/AFEx8BvLvu2jC1g59RawLtsZ
	ChhGXXt0GU1sv6S87vij6FFC6qWfbWVtn3ibuzKv+H36qTnp4whHo9vGgbr7q1VP0doiAm7mg03
	fDQqt+w0RvjJ4B5y+MQMYeB0HoRrRY8NaR9pyDD6dU3HZNY41DsxAEywoC8eyNLOz5Rr7/+lKXR
	3wXE6skbUP6bV/0rRJzJzDASQyjCaA0jTvX1VKdhkoNJVb/J468QKCRq8gLGe/rRa/b3NTEKhgb
	8PvzSMchX71RwSEHkuLOSLSOueQulYdvQvVO0qnwqPnuuxcUD3NRIuJgN5W2X3KQCLD57MyqmJE
	tHN4wR2ULQrdVqLY/UXZdlsUBRe49fNttAVUcYKpUUw+cnsesiZaA8KrNAmVjtX5UJ47q6qbX6f
	a0lDHjzwzqB6oQujhjQ6u7TfZJqP2G2ZeZj2EEiGfjtxbplICCCUJ6R0=
X-Received: by 2002:a05:6102:8692:20b0:7db:b3ea:5610 with SMTP id ada2fe7eead31-7dbb3ea5d54mr697094137.10.1797269612493;
        Mon, 14 Dec 2026 09:33:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 33/39] doc/functional-bap: Document broadcast restart test case
Date: Mon, 14 Dec 2026 12:32:48 -0500
Message-ID: <20261214173255.1070867-34-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe a broadcast sink synchronizing again once bluetoothd of the
source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 46 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index db9113b3ae0c..2be6aefe339f 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -683,6 +683,52 @@ test_bap_broadcast_ac13_transport_acquire
 	Unlike the true wireless pair below, where each sink syncs to the
 	BIS of its own channel, a single sink syncs to both BIS of the BIG.
 
+test_bap_broadcast_restart
+--------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source.bt``, or
+	with ``client/scripts/broadcast-source-ac13.bt``, whose two BIS
+	the sink creates a transport for.
+
+:Steps:
+	1. Sink: ``transport.select <transport>`` on the transport of the
+	   first BIS only, answering the broadcast code, as in
+	   test_bap_broadcast_transport_acquire.
+	2. Restart `bluetoothd` on the source, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Source: start `bluetoothctl` again with the script, which
+	   broadcasts again.
+	4. Sink: ``transport.select <transport>`` on the new transport of
+	   the first BIS, answering the broadcast code.
+
+:Expected:
+	1. ``Acquire successful`` and ``State: active``.
+	2. The sink loses the BIG and its transports are removed, including
+	   the one that was not selected.
+	3. ``Acquire successful`` on the source.
+	4. The sink, still scanning, synchronizes to the broadcast again:
+	   its transports are created, ``Acquire successful`` and
+	   ``State: active``.
+
+:Notes: Once every selected stream of the broadcast is gone with the
+	BIG, the sink drops the streams that were not selected and
+	synchronizes to the periodic advertising of the source again, as
+	when it first found it, and finds its BASE again once it comes back.
+
+test_bap_broadcast_restart_two_sinks
+------------------------------------
+
+:Setup: As test_bap_broadcast_restart with
+	``client/scripts/broadcast-source.bt``, with a second sink running
+	``client/scripts/broadcast-sink.bt`` on a third host.
+
+:Steps: As test_bap_broadcast_restart, on both sinks.
+
+:Expected: As test_bap_broadcast_restart, on both sinks: both lose the
+	BIG, although they are synchronized to the same BIS, and both
+	synchronize to the broadcast again.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

