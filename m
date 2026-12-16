Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436465;
	b=CYlvZcW54dq2CMeoj8HaHIJpRQcDGRqLO/x3k98Pz4X4KjJFdCg2bJ24JDYA4yO22c88
	 q6MeVG36HS58UT398xIv6lh9coOTcDq6QbsGrBiTryB4Eexj5M10mNE5uY0tL1Af4zJpM
	 U0TSVlt+eV03GOVL0PPUqcriA7Z0xTb3ogrIuiHHnmzmr1T24lKwfQkkPJJjoxEq0yPlY
	 2WflPPJW4Ykutk+x6LAkwnHdFvp6cE2zug+QkI+NCPUmwHd1S5kQRwH8rY+zqEjcbTBNh
	 gtGvvbYsM9JPzng/slUrUo+DNUR0V6Vqf2fxk1ybNcK7ZvHvuC2olbfgQS8xHMxsH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
	b=LkVDcSBuSzm5nXOwPMzoCZDBmRV749QYvByQfMnkZLGXBNaNbh02pUeozaQJF3T0hT28
	 BlFgy9BtGsEbcQX/aOSQp5KaimILx57FIK/wO6Bjs9iIVnIppOhWYrtqwA4yJyIPJKyVF
	 aBWqEVOqAEnBeBKEgOoTKbUnbFOyyw7rQ2dyxUYXTMBEI3cCSO/W4eK2BZ7BF79cKKyga
	 02IK3ou1Zx0dGuLtQcZ1bO4WJ0DqTT9xjO2sK78sG/RrW6ZwYsERaEX2NfjTjkaksXvlL
	 Doeld3pAzLN0bId4qjLZ4i8wg+sjbYJMh6JRkuNgRSWWnD6s/DoUOydeocWDUqqtj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWWxj+EJ;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562CC606A326
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWWxj+EJ
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9906870a9baso940791241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436464; x=1798041264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
        b=vWWxj+EJpF2efuLp6EBJtstB2t1YeO0vB0sijzlBMkxDtr0imX4GQVfwcJU4DuFWXt
         /vVv+hzY2kSB7/xZOoVwxocd45WLDZopM8dOWdgn/nAbhIgtoZ/zJPLig1606tn+loh6
         G/BUilJTo5Q1Rr1B/5UTwywbpqfqtn/qMAO6RzHtUBnVpOyegGHsDKIRzqNQFFTee0J8
         qGbzFA1gzpC3i6oIh0n8OgjkY7QEZ0lNczwbQTpwDgjLhmKPJS69CkGo/v+r5TFkAmKO
         zYCi0q3U+Ai48qjA2NlE4oiWwDmeI8oxetlQDodpwdmTKg92v96S+vPTg6nv+IELO/ZO
         +RDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436464; x=1798041264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
        b=UyaFMPelG/A6N1kHn6d9jlOrDJI6QqX59X+9o/P5jl4TaWooAge3C2P9ra6u6E1SAj
         3gHOWSC/Ex6/PqkECME9YaRpNk7VvnTnoTzdFsfccATE/9CNVWhz7fiOlezC3o65PoTU
         7HZ7bsU/079siZl/ETOjtRgcI1kJE6sRgYfBFfO6t23ZdPAg8OfKbG4jreXi0FjF163F
         C4xXlcl7RjIDAmwSUZ5fsOLNNTdZ93njmyiMGybPh/jMSIgaw0ZO4bd8GSBHAsMRmOns
         1aKlvcJ3lqjW2vFAlRj/N8kn6Fc7IdGgEypFUK5xmvf6XF9ub/NV8i0rqavSs8kjjMMm
         rBuA==
X-Gm-Message-State: AB4q+uEqPw1HlzUAHROYtNZtwcT6d5HTgXWFw1FD5xeoQHfTQfcAh5A/
	rvh2GLund2FbCG8+xC6XsKb6giPzeTeL5VdIuHxG1xNWvRsa7b1QG7LDhC3hILAg
X-Gm-Gg: AZFdTZegiORStIHM1+PvfsjA70MV2I+xCrIw7o5IYGwFREqPYp12TrXs5KQkzxR2Mty
	wf0FVyfNNPwfa59gYrsjFc7dTwYsqztRnbTzrs5bf/ocsT2xvL3HSB6elnNpUQO5OuZR7YsQl2g
	vSWNs6MsDcWJxJewVmJBHVXNYMavIB5IJDkgkzndRHE2irJa/y02Mhw3RF6LqQMzMMYxgupzw/F
	JzREebSaLoFvS+urJ8L72Mc5lnOmBAP9Iai1HnP0qE84POZOsJYGFYl8uxyX9/Ozx6AEW46xdz9
	Pd4it3cAoRNTGrtY5U59489yJkUTEnGBOz+6meajcNUEHujmFa5soQhgvAkPDXMdMLiMIkdHtrf
	0D1gxdv592qNQR8O/8/lT0RPx8bor7RaWcKjOawhYuUcSuKWGcw4QXN1VFPjwYegQkAZs+5zNm/
	Pp7gnFO/HHDGiq85GbnJu//te62OXm2TX816Txff5V3WKn+/N/2HAKzBiOdRX7cYGphzERJQMvQ
	3/ji5NTCplWydtsHHu2BsdmY6Up/vfia4Ag/L/XBmUDeVfh0KQuklvS+XvBhShWannfZf0n6NqN
	/GpWSZ+UkOZK0Iio+SHmDpcPSyWgDzar4NA7h1wuPEcX1I3u4si6qaRapBMv8EjTTrooVOatX2M
	d9FPKedXMN6FP98OSaTSDCQPrCIuR2FvSQN0IHphzNVCEUh8/MWFwEmrCHQLLPYeaCXZQr0N2wg
	5s
X-Received: by 2002:a05:6102:1620:b0:7c7:f976:ea9c with SMTP id ada2fe7eead31-7dbd019f112mr1756620137.13.1797436464255;
        Wed, 16 Dec 2026 07:54:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 01/15] doc/functional-gap: Document timed discovery
Date: Wed, 16 Dec 2026 10:53:59 -0500
Message-ID: <20261216155413.91596-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Use a second client to observe when the scanning client exits and
releases its discovery session.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-gap.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 4dfdd929ede4..0539d1c71206 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -137,6 +137,24 @@ test_gap_discovery
 	3. ``Controller <host0 bdaddr> Discovering: no``.
 	4. ``Device <host1 bdaddr> (public)`` with ``Paired: no``.
 
+test_gap_timed_scan
+-------------------
+
+:Setup: host1 runs ``client/scripts/gap-discoverable.bt``. On host0
+	start `bluetoothctl` with ``client/scripts/scan-observer.bt``.
+
+:Steps:
+	1. On host0 run ``bluetoothctl --timeout 5 scan bredr`` in a
+	   second terminal. Let it exit without issuing ``scan off``.
+	2. On host1 run ``show``.
+
+:Expected:
+	1. The observer reports ``Discovering: no``, then
+	   ``Discovering: yes``. The scanner finds host1 before its
+	   timeout. The observer reports ``Discovering: no`` again when
+	   the scanner exits.
+	2. host1 still reports ``Discoverable: yes``.
+
 test_gap_discoverable_power_cycle
 ---------------------------------
 
-- 
2.56.1

