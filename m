Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005893;
	b=scMrJNqytlzFCIpRP66PMp6bwPHQuOA6dNBcabSE5e7Z74dSYxvIGeZpzW50srmxe3dn
	 gERgUVtzbraNlOqJwP7rx4HPMJCATkwYz908UIH259KtelKW/rthKUUGyu4BBKHM+OJLv
	 K6Gwx2leY3xCpZTyqLG3azcd2mqtXFnYT8WQhOELBxsazNj6fYm++FYrXwKRQ+oTly0Ua
	 HWpUv8x587nIjj1j+zVzB82Kj+XMWFhEnjz/XPbe3UUutOH0UvwMoN/fap1uUKe1h7z3a
	 8Adg1x7cfmJh47cJqmygBzqF7vPQT4G9DSpuwKMmztwIK7Lo1EWdd2dRYLqEoXG3I1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
	b=wcOhzW732v4Me3kKwpxGuiG5OEXhDKEOG/Rp3D9UXq5nd3K+G2DnQtSPOfX6a9Y0VFms
	 ptXeRP7uzTtB6yFVyUna9P5FiJ5HVGtN/7jRZ6qqJnilO/rN6+yoRC83iCZH0eoB9inS5
	 5gFoYHqhFkCc4CYXijtv+VwkkmDo8P6/M8DvcMx6RcimfYx47DpJ8XJEeJccc4TFG63yf
	 2YSxOo6GJ0HkHer7lMbrGKpO8vqqKyyHzcLwKXz5vCcCmrttHx+jmJPHGcW+5tl4OnMkf
	 aeTNRkOAdFKqwV8am9fyRZ68fsXwGPF+VOCTdS+KRIE0Mp/MZ4Yl2gFSktl7hu1Pvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk75uG3O;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B94606A6A7
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B94606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk75uG3O
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso357230241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005892; x=1797610692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=dk75uG3Ot7oiX17XW1Vy9APjB+WZZOMLCsBiJonS6g+rCbPiXuQkhuubQWwmWaDR7h
         26tgcX6bSh9jHLrRaFLJ4g8DINIoUD2d7LjUBAWuofZQRVz1ds9QuyxZ/zv/TUhFAT//
         pAZFuHmnKYB2ROYI3cjVTn+FfwR1e5S8eO4DhWek25sE+TSYEqs7nVOAY0bCy0uWqGxP
         nqHmTghFWAzMUPZwdA7MoDGSUJp70I6K20tjC+htWGK4A88FcOVm3GjXANqcb0ETym7z
         s428G6Y8ZtT2k+PSYitFJV8SBLnG/MoDN6AYSZ3PrZTH/lv5x7GAOek8cf8NefyxLBAG
         tirQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005892; x=1797610692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=p+YWuP8L6viSFlkqFnIVvn78P8TFCOkbnEoyvTd779GvBDeJRhKAqmlZ837hxuc/mf
         WQxx6gXxZfyM5VCOooyAVzswbEHUUzFIJFtIbFQR2toAt2GJTQz6aXdwWvcASHq4fyLS
         qWqzghY+XF1LqNeT1Mtt6AqgUbYfILKdzDd8WrDbN9AZYFPu4DgnTytJ8LYDj2TWzT+u
         2fH5ZBFcRW7zuCUSMR2QIdLRXXqAbg35kgxT6ozIdB1cha6Bkfk3sUUYvbRXsiqWr35q
         EVp9In+18KA+yiEy4brgJcqJ1et5lqPIYN4DNfkf7MmUvt2cUxLvI8NQt/7LpmwwLW+J
         Y1YQ==
X-Gm-Message-State: AB4q+uE+ZN8n0lNkAcKaeQO4+ptUAtsJsSJWz9kaenm7YEjWR/fy93XO
	dqUK1DY5yFfZnIy5u1muuqZNNueMYiOqElyrJ8/LHNRGXM7LBd+s9cCs4QV2AEDg
X-Gm-Gg: AZFdTZdWg3Q5ZzPkwa9wjC7mmtK53QGh2SfKfxTsStsQgxR/BNGc6SbuKJdbiUmtQG/
	JVijyl5lWiV9s5+ovinBZL5ikUPKoFMpAhKPcaABJOKOjJQHMLkUoQd//9AXKws0rVFx15kGTKc
	czWWad8jDSELxf+tXlTcFwrBgv0IXqnPP2u3aFIl/Q0qwOyDpJRR5Y7/c+wkSySqbbBGoct6iwn
	NHgFDyXQuxolPGRYBBEg3HRpef6oj7DJ80tRnaJW01KRREgbImiowgSMzEqknar2rV/0+uIZPQT
	ksWGko3mQNX0C2PWOaB5YvaquRerKvObCBqOx+4i/pWSJeIulWQrEfNqMUJUgu72SlKgk7cW/g5
	+QimoyKsHfyyDoj+8uaHjmCpcsxRajAENKuS8LAn+fj4XlMP6D/hohc01+JhIIBfa4+O2yZKbCs
	jbh12iMaqh6Hfxb1+DNLXCH5Wi7wGDXLx0u7p6r8W1CHDK/3ph52fjduAo3UAjVriPMQLYkE+1q
	LPBUo3IWSZvbHKmpuIFLd3dx4R24rP7HkiI4l0Cw2hrxmiQBpGsSVSatoUYGFT28Vakt6LHn6+e
	E4yHejIR3BwVaMAilWVhMrK9AS0zY+U8QHiuNQwTGnb4dznL4Nnil5A6pu0lT3SPpPAEEmLAsDr
	HVF0YXuvgJ6qMJNGBPZoumdi0fHyK0kbHyr9b07AWfqXt4CFRwDBXjR8=
X-Received: by 2002:a05:6102:290c:b0:7db:e27:8a72 with SMTP id ada2fe7eead31-7db72d75d7bmr2411823137.1.1797005891628;
        Fri, 11 Dec 2026 08:18:11 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:11 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 24/39] doc/functional-hog: Document idle test case
Date: Fri, 11 Dec 2026 11:17:28 -0500
Message-ID: <20261211161743.4125097-25-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

Describe a HoG device staying connected while idle, its reports being
received once it is used again.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index fd5bf2ecfa81..80a2e968fb7f 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -270,3 +270,23 @@ test_hog_discovery
 :Notes: Checks discovery and HID traffic run at the same time, without
 	the connection to the HID device being dropped or its reports
 	lost.
+
+test_hog_idle
+-------------
+
+:Setup: As for test_hog[no-sci].
+
+:Steps:
+	1. As steps 1 to 7 of test_hog[no-sci].
+	2. Wait 10 seconds, the HID device having nothing to report.
+	3. host0: ``info <host1 bdaddr>``.
+	4. host1 notifies the same reports again.
+
+:Expected:
+	1. As for test_hog[no-sci].
+	2. ``Connected: yes``.
+	3. Each report is notified to host0, in order.
+
+:Notes: Checks an idle HID device stays connected and its reports are
+	still received once it is used again, e.g. a keyboard nobody types
+	on for a while.
-- 
2.56.1

