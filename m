Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005896;
	b=khlOU7/ANkpF2vmmrsAKRq1GugPNJlpJE9qFdgS9KwTJo5APzx76RVxTt15O239/jEo2
	 aH/u5rFZYcI9cURa02xEzp1waspwG3Y1w0cz5AcMljqGFfPsEM/C76oPLLAGjeFOzD8XK
	 m5uZzRhyr8mzrBP/MHNu/SLEsIr3bKVwNmlHb0cL0kXQgp3dM4dHNYmprqdI1L9Edkerw
	 mKot8oArssAFX6rs+0IqUR+GRDgHJXPWyY8WYo5dFNdMKdr8uNmrDx7LeMzYu6JPhmVmf
	 RKBJcuevby3NLEAqxi2bXdgsk5gW9lbdo7qMYRrkaa2LbHg1udiC+B1yk5fx2soT3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
	b=txfzzG3/7WjEbkTWJmhuxzva6V3WEhdZoH0Nn09VPfZBwBE6bPqMERThFhCjvIrAi8Cl
	 h2T6qo/jTVwByZZFCokF6zwZExJLaFVezpnApz0CqXsLzgF5Ef8t1Y/g/UOVdZ6UTAahC
	 Wg15S/7Ed2J2owg5VywwFEr9XeWIA7GPscRJUhvr0nNiL/pIagLQo85zjRwDAybuNjNHe
	 4MC8KwAvkGtX3vXifcuxgzpyHysMOFokpC0Q5okdLh47/kIFKbnAac9YDubB6kBbcaujX
	 U9YYno/qGaWa7PsaFgntK3tIvXk+xsrX4G4xlibY6DyIHR3rht90YiBow6G+5soVqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNJhfIdU;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F1D606A69F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F1D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNJhfIdU
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db135ccd09so432955137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005895; x=1797610695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=WNJhfIdU875BortcQafAO4Wj2KhHQTpIKDKTEUvCPbZEYyoaazNfZIxS8J/LBByjYl
         7aicdd6JkE451V8BVsGbVG2L+4TgtdYGP1a0DTvgVIbV56Yvcz6zqsJSII0toFeuBcTd
         b30/thAufmstg4IeGDSQjypz+vUsfzXNBotL+OMk/3sB4nlhI7w6GSFlPpBz6+6YO6Q1
         f3tRoOxyPfaeJ6l9kagrw6u0jGRVfJHAzV+c8J9pUPW7E3vyK0i53JuiDqqz6NreyDz8
         XLyQzB6QChwt1emkJ0jy8b8sYz9EGh02J5ny1F7Om788loXbWqRmRr/45MGgqzk7p3uX
         Cvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005895; x=1797610695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=pz+cGxkzBPo+B4JLjtLFlCh+o6mGUU2tYW+q1drz2SHZGB7OgsUr1Z0DbPt3/qBDbh
         mvXAwGKTRL5xI3ihFKXLPQ5Ck8H2G4UvBWiQjGomvCZq65a16BdYKcW/S0Xv4l0dzaNu
         Pnuqgnlr1SCCRnZhQlOUSFhaeYbHu2FuTRzqQZQ8qPvRyh8VF1EcxxhefE7tZlxPcJLk
         RIg/uJpnQ2Vyt6zg8wwsN+LKjSEQpCvMk2XjubUUFWuoOHiaIvTErn+GMXQzPQ+dGmzA
         qkeYYc0R1HS24aIdxFExkwYpWImFFsa+1rMhFrZFJyYMl0mnm/IZAesQnUnfZ1bwFC4F
         sINQ==
X-Gm-Message-State: AB4q+uFhOSH2fQlh6o/ml50sIjc7Yr2a7qVIBhXylE/uDhMBOzzs5y+A
	VuYgj0woWmnISUkzeJGhUjVLZmsZYvjM1OWgPXatyLgDqsP/RsAm77J6ghZu+CUg
X-Gm-Gg: AZFdTZcvsguN5UC5wg5T0KF+LYGs9fjl3orHpjTRM9PStZHRfOqTP36xubLqYVKY/Dr
	2xRLQoYSNb3WduMV6pa2ZygjtHzV1oM4G1E/Mb9WOoSG3gE806l8CNuadAHxgh98ULwQvfF8Dj9
	6MrRDZJDQwCrBfJYFAnf4I8Thptxnl3caTyFaPCOw5neaMN0T1RdxFOK6ezQlSe0qqvuEa4dRv7
	n3DHv74Ra0I2ATsWjOiYagLoXB77Fx4bl8pM3v1bbzj4i5+Fog2Nj4WTjW4/wIOvFlynVh2iqc1
	PqH9CDfGa/40MQI3rBFpLOvcH3aWDW2HE3wswNojrSIXla36bPhkSu6P24itpD+VelL0t1VlpIh
	bzijVp4576CtsCBRAxBT3KQc2KemBEKAM1fizu0ClJoH/d7C0LnIx+Wd3G1vC1LFVm0RhZPig3u
	+P419w6Y3lVsV2jTdo9SWQ/ZMmZZfX97exuolzC9vFqyxOm3/Y5uD+XfY5imiFYGVfWkn5o19k0
	rxQOBwhA5dQXVm7zmLPOYtMdVXP0K46qMXW2qghakpWdQxzD9QKiEEiYeeViRc9Eo2y/kg3rJbk
	qqqAph6P3JgO0oTe6ijrznH+NnsmBJo6xcsk5630rBfvPJnzMYQYV1blGLdJEiYRdc0V1gAF3Qo
	pqkc5MPqXjTf2t6O74s71SEXKGVk4PF420fpUT9j8q4QqrqSOCZH4mRU=
X-Received: by 2002:a05:6102:1492:b0:7da:ff28:6150 with SMTP id ada2fe7eead31-7db72d77428mr2750970137.4.1797005895573;
        Fri, 11 Dec 2026 08:18:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 29/39] doc/functional-hog: Document restart test case
Date: Fri, 11 Dec 2026 11:17:33 -0500
Message-ID: <20261211161743.4125097-30-luiz.dentz@gmail.com>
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

Describe a HoG keyboard or mouse reconnected once bluetoothd of the HID
host is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 80a2e968fb7f..6697a22f4e17 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -290,3 +290,27 @@ test_hog_idle
 :Notes: Checks an idle HID device stays connected and its reports are
 	still received once it is used again, e.g. a keyboard nobody types
 	on for a while.
+
+test_hog_restart[keyboard|mouse]
+--------------------------------
+
+:Setup: As for test_hog[no-sci], with ``client/scripts/hog-device.bt``,
+	a keyboard, or ``hog-mouse.bt``, a mouse, on host1.
+
+:Steps:
+	1. As steps 1 to 7 of test_hog[no-sci], or test_hog_mouse.
+	2. Restart `bluetoothd` on host0, as ``systemctl restart bluetooth``
+	   would: stop it and start it again with the same configuration
+	   and state directory.
+	3. host0: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	4. host1 notifies the same reports again.
+
+:Expected:
+	1. As for test_hog[no-sci].
+	2. ``Device <host1 bdaddr> Connected: no``, then host0 connects to
+	   the HID device again on its own, as it is bonded and still
+	   advertising, and ``ServicesResolved: yes``.
+	3. ``Notify started``. The HID device does not report the
+	   notifications being enabled again, as it keeps them enabled for
+	   its bonded host.
+	4. Each report is notified to host0, in order.
-- 
2.56.1

