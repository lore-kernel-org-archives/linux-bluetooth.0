Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436467;
	b=mVLsg5WjbugO3wEtDWf1EKnYzxOocCBZzNGxdunsrPvbCqMldgCQhDAXCpRFrvZclT5H
	 mkNv5gqhH459srseAR0bc7SpqmgEkzch/vsDUU6C0/cEMXVSzU+KnGhLsKOTux1Es33bK
	 /pWjzEOQptj8ak2ydgx4N2eOpu6OtImwbaRe+LBPSNTaM76Ts7cu9YnhcA+RsRTziBrwM
	 4MQUvztDaIWJHm8m1jZH7cbgmpscCq2auL1XgejdWsHeC54VkwAG4jrCvbF/94dSjWL/S
	 a7nEUQeQPVopxQwAlsCmLqyvxsaEYEw1GseL/sUg49i0yzGHv3RZXyyjW4QUl0832lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
	b=vEyy0s/NNHfvZ9FvW6Aqk2ZKrJvBAZ67fjCcZHN1FILpdH1FZ7rL/3aAB1Q2eWmpFWRf
	 IQkd+phzigZmyNkQCTgwQLkfLVwLvQCyKzchlA+YRnoi39cKN3gElX/vbQfhfoUXvfRrm
	 HgQxdNTUDCNpX3Qo188SiEseq8u8P0JSEUBtDRjxHua51Wo6HHijyuPFVieMeomcuIDGW
	 uTavt55+EPB0UdYB8MNy2MBGj4jdTrE68vHg+HcvYhB8rVlxTxahl/kOHYKSW/swuYOO5
	 +ZSkStO7cs/k8pQzgxvpwecgWnE7dv4QovNJfNuadp9OZDLvcoHNqOIitVHj4jJtpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iO1XOKZf;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EAE606A339
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EAE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iO1XOKZf
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso720188137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436466; x=1798041266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
        b=iO1XOKZfKd8VTXnCzpzOrVLDxH4/mYLtUO28gsj4KTEXUh7SVm+/6MvR1/EvnRkgWm
         ij5dCCRqjcesBpXBvrKEL4MtFKPflGwrYVhQ0DymVgJbgkv739fY9YRZudJhxj9uWlNI
         ir/dsxqYnmbuNji6o7hPWV3kiV6D9HyI7l1oyKWxLsKlagZSj3nCbOjWlb9ecuOvPeJH
         n5UuYRaQpb1G+k1ATt2YuZvfsLrslMGw0mT/PGorRmTLsVJKrlF5DFtt8yAeIOFY3DMA
         4Ga+c60G/6/5H7csnfd1O5oJrcqVT/ntUYdrz/VHRnW60uk4AZ76Y+mabV+6rxR4t76d
         LsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436466; x=1798041266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
        b=UNxAppfqwv+kdLVB0DDvquwjw5MFapgOfoeHvm9gCTtwgnwXyfAiynNdSAjbBBGVF0
         V/H59QG1fP3/X4HNZetTtUal9xkf73MhpHza4ZaiiqWOlg31jr4uNlfmBjGekcBCHDU1
         aJYAlxOn3ar+5PciD6p/uUofJ3e2/rUP7IzsDNABIXlYlhRnqoFe3RDKen5X9BzXFvf2
         C5gwo8EkmpkFkki0raTmevGJXyww68pZsyxNj2kM3FGcegxrMw3tivVOKehqo1Z2gSm1
         rTRzbclhWvuHjP2SuQGz45rwqsMb5O/CprsFg8QxK8/wm6EQy27gMRur1MZi3m8/PlRH
         5Lqg==
X-Gm-Message-State: AB4q+uGYiJrQhFDKUA+WHU8IjNVukrct5/MxpzzjkMmDxkuzk8T8Fxx6
	6Un+XL3fq2Bzppg2o5uAjeizggeAX3DZWn9HpI3K55+nN8ernPyt0cfeGAE67KKW
X-Gm-Gg: AZFdTZf91BKFyy4Ud9IPYo0XfQQjYh46gWBaIFokX+95nEF2pvg37H7bA+aQj3Lb8tl
	6fBG8cUWxW947kChqhxZQ+RszGDAolcbm+RXJQCjUfYvo69OjEQlu/I8QJfXf/OGT/kgjHxEBp7
	oXOmS9VETIaVJefLVbB72bx61gXeBiYdUvimajyihPJK1dNZIAFl+E6CPoLBcz/apxoLo88O2ca
	ezvV6J+FdwnUamlCd8+jaI9mpiF13MImDFnuDFCqGZRNknSSNQmQiVZEEVyDxOsJJLp4nH7y3I2
	Z3f6o7Od8FFYf21S9mq07HddItTmfHZnXoNUPG2i6FpdRL01MxE5ufZKOpxln3+GfZGM7MBLXoC
	q3SqE4Ed0x8HXYGnDvIh56M9vRw+5kWQv2RvLpcWoRA712EiXgbbS4R5q4gmNg5tICUlaMoOe/D
	d6LHGPggpca9X+yQnRbEMO2+AfhXOjm8hwfC/wQght4UqbP7XNZHyXNYm/HujDeGS5CPwQvWtGU
	qVU8FJny2+z61MraC1KZ9NvASaitwffUXOrQcvAUqiNDzm9Eu6PpCdipE+oVPloQeXg2+6iGyk2
	UOBfiYkRQEl15+cK3Y9+J8ldBHjUSGutMANmMMbeu1b2wRwHWaU9UMY6rm3LtnS0tkMrZtKAHrv
	h88eyXeBxOfNv3u140Nbjc3b3eAcx7WtQtPkFGSPKDfDOBkhxMLNmdzA1q7opBz+HVTyKDf47Jg
	xe
X-Received: by 2002:a05:6102:848f:10b0:7db:19e5:ca04 with SMTP id ada2fe7eead31-7dbcfeebc15mr1052502137.1.1797436465725;
        Wed, 16 Dec 2026 07:54:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 03/15] doc/functional-a2dp: Document HoG mouse variants
Date: Wed, 16 Dec 2026 10:54:01 -0500
Message-ID: <20261216155413.91596-4-luiz.dentz@gmail.com>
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

Include the mouse reports to send during SBC playback and after the
source restarts.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-a2dp.rst | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index 20927648009a..59e3854b27fa 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -220,13 +220,14 @@ test_a2dp_inquiry
 	2. ``Device <host2 bdaddr>`` is reported.
 	3. The transport is still ``State: active``.
 
-test_a2dp_hog
--------------
+test_a2dp_hog[keyboard|mouse]
+-----------------------------
 
 :Setup: As in `SETUP`_, with the central also running `bluetoothd` with
 	``ExportClaimedServices = read-write``, and a third host running
-	`bluetoothctl` with ``client/scripts/hog-device.bt`` and
-	``ControllerMode = le``, see **functional-hog(7)**.
+	`bluetoothd` with ``ControllerMode = le``. On the third host run
+	`bluetoothctl` with ``client/scripts/hog-device.bt`` for the
+	keyboard or ``client/scripts/hog-mouse.bt`` for the mouse.
 
 :Steps:
 	1. Pair, connect and acquire the transport, as in
@@ -235,7 +236,8 @@ test_a2dp_hog
 	   ``default-agent``, then ``scan on`` and ``pair <host2 bdaddr>``
 	   once found, while streaming.
 	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
-	4. host2 notifies the keyboard reports of test_hog[no-sci].
+	4. host2 notifies the reports of test_hog[no-sci] or test_hog_mouse
+	   in **functional-hog(7)**.
 	5. Central: ``transport.show <transport>``.
 
 :Expected:
@@ -248,8 +250,8 @@ test_a2dp_hog
 :Notes: Checks a HID device can be discovered, paired and used over LE
 	while an A2DP stream runs over BR/EDR.
 
-test_a2dp_hog_restart
----------------------
+test_a2dp_hog_restart[keyboard|mouse]
+-------------------------------------
 
 :Setup: As for test_a2dp_hog.
 
@@ -262,7 +264,7 @@ test_a2dp_hog_restart
 	   ``client/scripts/a2dp-source-sbc.bt``, then
 	   ``connect <host1 bdaddr>`` and acquire the transport.
 	4. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``,
-	   then host2 notifies the keyboard reports.
+	   then host2 repeats the reports of the selected device.
 	5. Central: ``transport.show <transport>``.
 
 :Expected:
-- 
2.56.1

