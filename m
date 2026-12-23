Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065452;
	b=oJx/aLzRbGMbcTtzYVumUDZuJ1Gd+c5MrgfV7Nb2pp02PAD6XjxwPI1H+J0qQ8KmWEer
	 shYWrnbg1QF3FIBfDS4AWo+467fZoROlvTYoD4Isi8Pt8lfGFuNOWzQUZ0kdVLbfJfEEV
	 s07A3LC6Ka7VIGSlAPyTh8V6/zH//GCup3le/3fs2agTWnq+bODj2mmvaW4+1XAZ4+2wl
	 wfUpLVZ12Chx4rtiNekJSBQr3B/2i1PVQktGVkzpnKdLxvAYttaOS6tIqjZmBw8PMr7gO
	 WmDw6czt6PA7nza96VlxMWCHemQcPMxwMVr/TRJ4GTcnNmpC38rqyYAYqUjDeMDWMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=215ghjpB4Y4I+500GTvRotnP6vDJqLQXoe47BLUwszc=;
	b=POp4BpsCxHIpXkiXiZiMDLUN3T6xWYvSlKrrpoFuh/Gtbo+A8qWbLXogNrX0mYBV/1KD
	 CXOnbam9tgBaF7YyBJlGf0V89N/g4x6uIIR1vayihHD4ZeefrEufiggtCH+dPT5Uj2q4P
	 BPSDTC+LWYmAnLMvrqdT0i3lbnwxh3825X5dw/cGOmvDYval0oFtu7n+Gfm+pfC6xR/0V
	 C4QvczUlfgpG55kfdQqI0DB2QHracdIclYmlX+gw91CkxRarxhOKKdPeNgUMfrDj78w1j
	 OTwU37fEm8GS7vSg4i4nRKqqdm895cCbttZGh7ssMa8EVTPYZAZcz59aH/f+fmgliVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hectorzelaya.dev;
	spf=none smtp.mailfrom=hectorzelaya.dev;
	dkim=pass header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=TODScUt9;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F18606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=TODScUt9
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f515db4bso20417147b3.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hectorzelaya.dev; s=google; t=1798065451; x=1798670251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=215ghjpB4Y4I+500GTvRotnP6vDJqLQXoe47BLUwszc=;
        b=TODScUt9jFe2SM1rYNTwDgOLvqhZynXAfhMazp0Ft3S7lavkDEsxwU8RXDHcc9X1G3
         R1hZKf8/yzeiEpe4LkBsSqitJK54YuUeNHan2ZM/4sH/bO77p6wOAzx9LmQa6hJuMNUC
         g5gdEunDnCxYLoOvvxwlRE+yKHS3ZJH62n728EJuNYjqzlbQ+vE/NgU+wTwmdOu7t9Pc
         G4i3ujDIJmh7SbsbV4bmqziv7E/wuedtF+MFGwF8K4sU3w7g9O7DjVQ+vEa8b1B+00Ob
         ljU4OE3bTWjnOfknnT7dywTqMQJ0Hul93rNMKXFip+jyz+2EXUe76fuZXmdt33H1AJzu
         cjSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798065451; x=1798670251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=215ghjpB4Y4I+500GTvRotnP6vDJqLQXoe47BLUwszc=;
        b=TvQgsDbGzqvzTvfmjCVK/WCsZN6GrnUeE7fb3YSZFDu3fGdwMLw80i+FksViLoj3hW
         GEgFI+CYM3G/OzC0t0lD6Els4wd4OU6iYIsY/zMTlQykKYynSPFmDc4Wy7hpCemFirEp
         qII2CsBJxgxPoq16WYT2m9Wc3ZUGadapIpIloOoLWARFF+fIC2qC9QhwGsKbx5F0kJOd
         WcH/grAhCvEP5E4xQkZt51TJ7oX2HUSbWPp/B9JPNKQICuh/pg+S/8Czf2bzaqGWdzUx
         hf22Bf5yR0pcxPaTFmdC2Ie5Hyfz+LwsPu9f1GsX35ZLRTY7UiJY863CrSpw/tpjKEwh
         Q0Ig==
X-Gm-Message-State: AB4q+uG5ulxMdMJNWmIcU6HyHD7VFMKcMDk1MMI59rEbCdrRbFqRNKw6
	EO+LDk5U3dY+TF8+G2hebmD9wOzhRDwP6o0gKvlWQtX1eFCE9zYYRyLOeVlNHQAvej8HdKgT8DV
	CH8RumtYF
X-Gm-Gg: AZFdTZeVpv8xlvmhYC6R/JuTJ/xkrUPcYqFGlEG8vnZwnIsErm5jowYKooqsb2OawzQ
	FipWIn45PBNkERiyoIGVhU862RD9dYXXC0uzE1rGCManDXhJV0A/8XacAtQSXhnUlvWLQMV1h9b
	F+PaAHhBH/cpyI6aFfMNebUt//OJ36DtKvpmGA36lx+w2ouH/NbefL4ZnEr7HDko6A7L93ebehT
	XOooHu+vx4eidUj4sUsAv8djyN2wDnDK+SOrTgas8PFC5g8PRxBZON46R6ggq7s3mASGeHxJRbv
	TEYA+DZRg/ctegsYtQlRNpHpXLMQVsqWawUsQfvvy5m2aXDGHT+KR+V3FCUprgyphwY+FENRJz5
	ppLcFrxpzx2ayfQ9dfJLKwhizhn9Kv4Gz7IMWVmMpDJ9D9pypAu0mPOPjZm5sIbOSRMMTUPKVhJ
	ch8H8AChY00JIgDiyaA4L2h5hk1tL4NE9Yg8wH67ybshnRIn7friK0N8fu1nm7I+0ejmN9NfDUg
	0KOSoAku16h2DltC3jKhSZmyMCaZgWnYxkoAL5B3g937lW0Y7172aWp7A6JWmmstYxje6jzPrU5
	7Tj+scUShyeUCWeQ5VKwsmgSlHFtQhvnZ5bVeGC7BNy0YvB6WlQpHQ==
X-Received: by 2002:a05:690c:c501:b0:8b8:ffbc:a487 with SMTP id 00721157ae682-8b919350144mr25079507b3.42.1798065451136;
        Wed, 23 Dec 2026 14:37:31 -0800 (PST)
Received: from g14-laptop ([190.150.67.195])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm68102037b3.34.2026.12.23.14.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:37:30 -0800 (PST)
From: Hector Zelaya <hector@hectorzelaya.dev>
To: linux-bluetooth@vger.kernel.org
Cc: Hector Zelaya <hector@hectorzelaya.dev>
Subject: [PATCH BlueZ 1/2] main.conf: Add RoleSwitch option
Date: Wed, 23 Dec 2026 16:36:47 -0600
Message-ID: <20261223223648.190146-2-hector@hectorzelaya.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223223648.190146-1-hector@hectorzelaya.dev>
References: <20261223223648.190146-1-hector@hectorzelaya.dev>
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

Add a [General] RoleSwitch option, defaulting to true, which will
control whether profile listening sockets request the Central role
when accepting incoming BR/EDR connections.

The kernel combines the role switch flag of all L2CAP listeners per
adapter, so the option affects every incoming connection and not only
the audio ones. Some HID devices fail to reconnect when the host
requests a role switch while accepting the connection.

Assisted-by: Kiro:auto
---
 src/btd.h     | 1 +
 src/main.c    | 4 ++++
 src/main.conf | 8 ++++++++
 3 files changed, 13 insertions(+)

diff --git a/src/btd.h b/src/btd.h
index 45d107434..90e5e111c 100644
--- a/src/btd.h
+++ b/src/btd.h
@@ -157,6 +157,7 @@ struct btd_opts {
 	bool		experimental;
 	bool		testing;
 	bool		filter_discoverable;
+	bool		role_switch;
 	struct queue	*kernel;
 
 	uint16_t	did_source;
diff --git a/src/main.c b/src/main.c
index d7b878f69..b86c88bb2 100644
--- a/src/main.c
+++ b/src/main.c
@@ -92,6 +92,7 @@ static const char *supported_options[] = {
 	"KernelExperimental",
 	"RemoteNameRequestRetryDelay",
 	"FilterDiscoverable",
+	"RoleSwitch",
 	NULL
 };
 
@@ -1134,6 +1135,8 @@ static void parse_general(GKeyFile *config)
 					0, UINT32_MAX);
 	parse_config_bool(config, "General", "FilterDiscoverable",
 						&btd_opts.filter_discoverable);
+	parse_config_bool(config, "General", "RoleSwitch",
+						&btd_opts.role_switch);
 }
 
 static void parse_gatt_cache(GKeyFile *config)
@@ -1505,6 +1508,7 @@ static void init_defaults(void)
 	btd_opts.name_request_retry_delay = DEFAULT_NAME_REQUEST_RETRY_DELAY;
 	btd_opts.secure_conn = SC_ON;
 	btd_opts.filter_discoverable = true;
+	btd_opts.role_switch = true;
 
 	btd_opts.defaults.num_entries = 0;
 	btd_opts.defaults.br.page_scan_type = 0xFFFF;
diff --git a/src/main.conf b/src/main.conf
index 063e68532..bd35d2268 100644
--- a/src/main.conf
+++ b/src/main.conf
@@ -157,6 +157,14 @@
 # some stacks) or when testing bad/unintended behavior.
 #FilterDiscoverable = true
 
+# Request the Central role (role switch) when accepting incoming BR/EDR
+# connections on profile listening sockets (A2DP/AVDTP, AVRCP/AVCTP).
+# Some HID devices fail to reconnect when the host requests a role switch
+# while accepting the connection. Because the kernel applies this per
+# adapter, it affects all incoming connections, not only audio ones.
+# Defaults to true
+#RoleSwitch = true
+
 [BR]
 # The following values are used to load default adapter parameters for BR/EDR.
 # BlueZ loads the values into the kernel before the adapter is powered if the
-- 
2.53.0

