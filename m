Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921441;
	b=GHrZYp7n3VpxhXD+O/uROSRNpJhhzywAaCCxn6HC/oT2J+W7Mj66IKKZZT3I3KNo9U2p
	 ik7XSHRd2Epc0gQFjSW/lNmxrkQWwa1k4jvGsAU2oN1jUWLymvB5N6t7nEmr7JjvJxf7Y
	 9GxMdiBeEtdNhyps+tBCawOjH9b5JDTtctJTlpQLSqguNpvFGjsj9rI+LPYk3gSaVrYvt
	 fLcYYGYCOQN785KKjq61l68TcE5WxjE4eLGz5bO37qAtv6wQiu5v8a9HrPJaioOicd5/C
	 +8s57jFhp90QsH2RV7unlZwV47/qCRnqKiSfiBJdeHMn8IjmBd+CL6K32iMKisZPQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
	b=rWPJQdVR13CjXtGw2ZtmIWVrI3hsPrKKB1+YreIwAtED4vnsn1PuJdGySMzwRUJNYGRB
	 dh2Dl8nB6ZkDVH24ZRRmC8bPqNnnbCtbQX5rdUheN9Pv5FX5EuvLImzQHI46ZLHWVdD6c
	 AhNQItrqcmN4bimAMyvKlFZLv4yCT5XFX7pixqySyUbMjLn0/z/54JgF/1b49ddIMNf4r
	 nRMtZjj/NEJ/bwOGtXECII4OcFMWinFkZz3zX7D+EU2FgGZv7D2amXriwTY/Ag2gMy7iL
	 RepfcPotaDFHo0kPUiWir+aLqVcE8iM749qdOHHaYQUz6GswFh6xk2kUnv6d7e+1Gmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ay9BHcs0;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB4C606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB4C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ay9BHcs0
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99f22e15866so1487004241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921440; x=1797526240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=Ay9BHcs07DTDWFEtPr399MmkJbAiEHdlhHIV0J/vzHf8qS5JfAyN882i8cYn8oE5K3
         hchdjvSZCycbgjRnS1GFxjfQBkSx+y0D2vlueDTAZnOMFFPoAS9NDgxbhXf8aZDMN4Tn
         yXFK8bwICm7qRNaenfQ48NczvKqWwDyDUbrO/95NzJyN7YnU47c5JsRgV9dR2CwH27nk
         PIiCaqAORTWY2Ahh6Xn6oErvk3dW5AXaNz2pwO7Y2bPKrGwF8I+17d4ab43S1GUb/CaX
         +WfkIgz7oBvNZp/fsRi+XLXradzmfvlWmEHBoP1y8Hwxr82HKCacD2henI10jREuN7CQ
         Uf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921440; x=1797526240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=ULCKrHrDZjxLOqmTeRAC3wotXRYIGos1LetMf9R5fUePR8Ho0iLylS2VzhBt+QO/zs
         7xUxe7DLincf/MFlTb1+jSiLMsg9UubHAe06yLPsAvs35SoNd0n/sk2SmXUOL+7IvWnD
         Ux3plUaMvYXwevjphoq6vz1I3efT0VgsCiLpiw7x56fvSJya5WSBtEqtIGwcG7yF5vy/
         N1N0l9eALWUasQVyGq4q69QJzyUcg41dr6pDyqm/u71bl1sT/0bsbaxkRl0iQwHgfrmp
         b4trproN78tIoRvidKReRV+YeODaOsFS5CnY/7IxOSna7yAxR8W5H1wJmGyf14WhPP31
         DQeQ==
X-Gm-Message-State: AB4q+uE8yBb/OG1WUZbTHnCB93r20kWNZsFUk8StwE8074h1K9/QaFWj
	A5jOE5UbIo8dnAtkxnTaxlAYtRjX+T7FCHZ0FSCFVEA6YqNUSBPnNQKI0dg9Wtlx
X-Gm-Gg: AZFdTZcXedX0HI2Z9I8PmZhImg4I+2sUjZ2F0Rruz/FCBTeMKm1nv7QnaTB6g/vfAOn
	TmhumFW3O5pvsAOrL1RaY+Ca/454FUg00S0jI6ASu26VGEdBSW28j8k2UFT7vxPYEQ11MfK0zYi
	yCwUNvuYeKe/ohJ/t/2EUK+/+WFzaMIGOJWcaZ/6mCK8p7IiUKw9YfieMcsCXz/jsyMOFOX1lSX
	/gMbIuRhk2ib5YEytdc291CJkZtLH9+TbfUvh3YMEIjydKcCpYZ+FJTbQlIoeGZssg/kbzkq1m1
	26vFMtmBfKRQQKD+cDcoZ+8z1hvNxawO2XwxpUoCUJ12g5WHyufs+Q++mAAimlaNL8I1mXRJacM
	7BWsYgh3Mytmuox0Z7GgAhOqBywSZ4hbEeKOUActS1B/5f8RbpkeISWIuyE2cRrOmczLuOYZScH
	Pw78gc/15u4CtCctCTBDFc2h6B02hUQ80X/3k1vIfiUYup8myrmYRMQ6bYkui2KEeLI5hRv9dzI
	RMVK3NlGnOM6/nnKLRgXWeRJYchhLuY/NpjwPzUAGpNV8p/SrCy3C9RiGFI8aoTyqrpOJQhtD2o
	j2gSo6nV9Dw8CZ5TnAMdzK92BFOVts3djTdVFjMC30gOT3TfGbLSifKtFu5kHVqPjBAl/GmRVok
	aLWzLw6F+JJOSvcIHozXLMh4FYSeyASl1NVTJv5RC3/uBpQ0AdLXWUfc=
X-Received: by 2002:a05:6102:390d:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7db48f2fc71mr4287862137.20.1796921439718;
        Thu, 10 Dec 2026 08:50:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 29/39] doc/functional-hog: Document restart test case
Date: Thu, 10 Dec 2026 11:49:53 -0500
Message-ID: <20261210165003.3579200-30-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

