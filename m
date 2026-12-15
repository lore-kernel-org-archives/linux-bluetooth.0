Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358539;
	b=zEgH9z19cRuc2M61mh6LK66hkX8qa2RAHa8C0k3MaxqwdigVdsO97uQUpSlELcoeJt/t
	 v3kH2v6ShElAfe9q7qS2QHFLrfno+Zt83MBTK3VcCUi/fDNXu2u4bYA0fzZbWNk25Ut+w
	 jQ83Dgvi+lj4MX7JLSKfZ2n4j4MQhdpYjxhwSNWP0mcZF7SawYgMtE9gz8rfSfY8tWCpg
	 qJ5BapX6VDjamAc3O8/+tOAFO/MjzsnCA7LpCMBEWkUGSxJAnNTOANgburP7YMt8HHeLQ
	 iZIU8rFOJSFJ8sdfG1pa/kaO9Tj0nB0aBfKNMFqY/tPOUTA9h3Pi7GhQWOLQy7IJJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
	b=cXYKPWbdh0kdrQdgyro3azxPWWSEk8cLn4MgB1SEzFlF37hf6U8hXucAgei+9UXPfr8l
	 kVMn3L4V6ub3AIg5tIJBbH6OcJldEccvEr1y/CVXck7vNrjy1TULiNa2WO5CwXT5gqJu6
	 lLeO6jiYPPvu2kbqLVL7R9kLyhdCKiIvrEyQumwUaCt7eGbUIUD+mkttWcWZ/iP3M7f4J
	 xRRAPUlf1EWOYWMjXdngVoR3igeUpr1XU3CJqLn/DiErRTjoha0CzA/LBRTTRVlfuSYnv
	 vm7OeRQJMPblDjvksPrxRyxIVYqI7e5WU4UZXs+kOrqxdZG5ktPvvvtxwwUnX68eM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKDTyvUw;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B97606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKDTyvUw
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f0339ec561so385277e0c.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358538; x=1797963338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
        b=uKDTyvUwgwzMu02L3BGzixxFAWk07bYSdSUWtgI5rOhsLdQHdQbbd3NQmYiEoT/Yye
         ECL7VHP+fFlHhJQixTxDb+2L038xKiB9q4PFJDAL0w+lf6GfAhwjpiCow15hD3U9mhIy
         UpGuJTVxBGEzjidp5tMLQTGitFlzj714TP5/PI8G3BJXMDGPlPsn4Zwq+EuZdRq0Jsz/
         J0VwoFO6UBFk6Sv79QsCibzt7xMoEsS/2+So56XOauzOyoc//sZ6PDLM3rjLp8zET76a
         nsePxN5Pjiaon2IMdj0byuI0ICP7aP3zo17PljD8O+Iwt8ib3oLJki1lv2BXQbWLzD0c
         I2PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358538; x=1797963338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bBqe1VAYmJNBGSm/+M++RpaKvcGspb2cvQyqh3nzFpo=;
        b=swkY/CFg1QQ3Bi+Y/tk4f5FdDQcvyHgETejbldUx103OIekFld1MA/8uiVya1pwxD1
         tdCqp2i+AKDeZOluniq7LwuThZd03po8v3FBAzGJ3tJW1ePY3K273hL7skAbv0VnJZ0l
         3csJN4fQhqGBSyp9DD586iMR73lvoGuyf/NkBGPu7myfTIb825TTSArO5WoutvEG7Ty3
         LCv1fC6vRtY8Is7o1UZiq2mSYtLlspvysXyrK9zOF+pSJqOh0jOQ1Bbg4Y7W/DiXoPfM
         kokbENmcLsjrnK7HHnIKfZkgwIA6DTQt+DSd7fX+SvkxBiPilhHaWxo8CY/zGWSj6UqS
         0LSA==
X-Gm-Message-State: AB4q+uFAhn/KPuoRxy1uSpqagBuqty/rhVrA+TfrMVrkp0W7xakO1hGi
	6Us4vkS6R1L5XGgqXPSH5BZowPUtTceZeO79IiLFyMRxcirpoPEcUty1yDpX2mJ+IL8=
X-Gm-Gg: AZFdTZcxmgXef2L9fhMDdbZ1zEpk0nsx8RN6pAj5GQ9ORRtfS92TgF2VZDBx5xVkH3x
	hDZR6pogem1R/g8YsBLQtRgVq/jxFdNddqP42J/BZjI+ickjjpm4c1uf0nhVP1IQ59KQ2Vs8nMw
	wN7FEQzPB4teQJAzBkvp3tertlB5a+rDjG5Ci2qT2LZyae5KQFU9k42swyOwI67CZX7A/ZTdlPa
	cAK5hlaRaEOqj8b5UuHXZN/GxQsdx51EkGDROXiFnvBkzDiGPyXqkt1yK2YHNfZ15QoSHnx2pYm
	sH86eGo1PjqttFObtF50fvrYyRPkJFstZczXdciFNJAMRIZxWrVw2Dw+3CDDiEeDEm1WY81EaaM
	fwY5eaW5iqICa5GMej3aAtqKoIA/YiUHLGyq0UrJh+lTIGg/puEK1abEZv0koZz/KFPqX+Nb4bQ
	Ih7Us8yRNUVtO0PKQA2JK5j/qKyw6OusH1oR9p6n2+vybkggzfkDI/Oi4+q0K+SUPyMSZ8KCeQ5
	m/QKS/j9nhpr1As9AnWLOALBvDRGpJdftqiNX1r80QaG6UssqLTKGraCrqSrWaQIi1slWiYgkBm
	o9FGuYvT2GowgWWyF/DNAUsxDjzbWG217P/ZGyZSBGDni0w6nxTRYAzIh1TvW/EJgBJwKJizqfS
	eM/lQKVMOJbu9TaJ1rHuli6qfEoz4pIt0HrH8JnC7EErswP9BlT9jnPw=
X-Received: by 2002:a05:6122:4011:b0:5f0:460c:c4b4 with SMTP id 71dfb90a1353d-5f1ab6bd9a1mr442307e0c.15.1797358537809;
        Tue, 15 Dec 2026 10:15:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 01/13] doc/functional-gap: Document timed discovery
Date: Tue, 15 Dec 2026 13:15:13 -0500
Message-ID: <20261215181525.1730655-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

