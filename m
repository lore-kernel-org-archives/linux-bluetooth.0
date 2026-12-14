Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269617;
	b=ggTTNBt/ruPTOWTmzjKGzgjmCRkoHQTS4VaTPPk3st++qZTp1uK/R21fBp2ScxZTke4g
	 IskhAKA2SzOoBoMl0mK/WTd8ZK8zWQHYZLsOslEdsZVqtbNtsm+DmfBD2EpXbzfblq0d8
	 AASR06Y2HL0TNiRT4n6pVDXFH0NTIRUu7RI7ilzi8CCgvvJzCKJz0aEAobbVBbBYylUkv
	 GLyT3FH5eVabgvA609Qwxp7BCH8S34d3I8KA0h4NYNaRQ5h8O5ReROFG3oCuZd3/dcn+v
	 AjZ2YGa+fD1AOHEJU7MF9l9Dtw4ugzNHUH8ewDKlcRI+15dvFw6hZEyPbWZFWSxkEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
	b=yCrLI8IvrUrmXAm14EBlbj9mxfXi8rbFxa7nrCxa45A4eYlSxcz9CXT7R9QCnKXDLBUV
	 rmIqn7P9XLBsHp6n3nmECYnhpp87MJfZueHBesoVEAIwi1spKf90yAEC8+55+hSjZzEqx
	 uWyg7AW0JwL2/f2ebqRTFSDNQHpXOg/9oM/t4xBAGHEox7C9gQibw418OxFjRO3yOYsyf
	 slCl0neBJR0S+57uZH1IQlqZc7k826yetDfyrMFJfbBFUycPVp628/ZYljavm/M0B8ZXe
	 cyfNZBWjiMAEQjIjdZycn4woAEyXZOyLOt2/sLQnj9jrEBqiAEBsyjCA8P4eW1P5kEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JusduLIG;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31174606A33E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31174606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JusduLIG
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2144434137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269616; x=1797874416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=JusduLIGNYNzPd+FLk8Ni5oMcBDcbYPGItGG97Kp/v8oTV1BI20JpN7RbwowF2jmpu
         u1nxu2KVSzaWxhf8ZlvnUq9xStQ+0D3nGY8AEOGmWxA3eDld+w8BaZpMExKIjwVQ2gaV
         CZ8V1ZlPnqCkPrTK1ROxKZ4Jh2NGPRaeFyjEJOFAbE6A3EUyzo4dACPJxez04ugpB/5k
         1jxBzwWXDbgM5yawMH3appggG8aHD11IshNyLDiKP0EKmo6Qhg3QYYaOUc4udlowlVo5
         RNjnDOJR6qCJH0zPIkIw3+7YnMyZ/E6p6QVzvQI0NqxSgvIf6mXugKG/RDJJDgEpQpuL
         IlsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269616; x=1797874416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=weZPjHDjN9mwFYpWu4ZuAIOb2aM8JUhDW05t3Sm8Bs1J6lc0eRN3I3O/EUQj+cK+fy
         nfe0nPxI3JTEutgMmrVFLbzFfpcO1C9gOOW4Iis/f3/ithWaEg57Osgkk371oc/LGAe7
         7h0wHaq0UteVbe6f0jaHSdrQSXW/3wk8qzUwG0i/Jktx9U2+96M/8y6OCiPiss8v55qn
         6fhjHdAAfI7CgAi8T1VJcC3q2n1jTk8wB+4nfYHqHSeNLb3mL2RDI5DhaX6IxcbawjCW
         vIOuzx9ccnmNQeFRfsIzZCoiiVA6Jr5CxsH2fiMJk4z6QNIzlxg+dNh2AKPs5wLjOuqD
         d+aQ==
X-Gm-Message-State: AB4q+uGCs/DhMMyWcwr+KPVr7ExpignP1ZCzNyYyH9NFIrt6Ly0J3u9a
	aAub3fQFGNJ20eLu3+vutCvnzHRHRTWqps1RwdgozdK55lMnpHVjfspHupMzRqUv
X-Gm-Gg: AZFdTZf2TkWihja2LcA2rM7jg1ajfCdRfK8sMLffYky9JGtzJhRziMlCZAEgjZI2cnx
	3gtzgpx2C4QIkAB1S1PeB3SnpG9dhyt69na4uQdOaebQTmdEev5B+SSjQ3aAUU/y7TmXS9IEruT
	rUu4yAzG5uO1PY6W1Sk4e4eRTefnuZ2ZeX6JXDipCOX9TYDR9sEa5NAaaC2Gr69e36lcWFgrsQ1
	VFdyQeA3qFUCZOaw+1aBUwxJzUGZbWEWilLEe7y7o3ptwuzjjNLvI3N7pBI3dABT7BUN7d97m3s
	8ocL5A4d5Ia9IYH7w9y+on/RVyzh0GXE+JaiZY678DOgD6X4/JvBwrjyJtA3o9q1gqsJPxjym3G
	s9wSgON2qah63j0Z6bS4s3gULX+CMVECW1qYzWyYV6WVwscwmCzNSiuqFBRMbQO4A72q/1CYd0j
	Hax9cEm4Sur1/T+GAMlPlRJnY5XmbbMKha8z0xNJcIswjyLKQSb52kfWnDkN2Q4Qb+5gJtmWx9L
	MuY3QC2GInEzVGASMNN2gYvcvwl3lwEk8JpoBC3wX67XoUBdOlIs/+U7v9nL+8tXee/szlJiRaB
	SbyZxWu1JGY+cCmzJUv93hAZy6z7UfT5Ics3WZaKz61I1x4uvsMaKQDSs4RnbbV44ENd8QDz/Ko
	IMguBeLody6X3y+oAF5nu9ZnrRXM96wOZpVeu6z38kNqfVg9AMq8HQG5q
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr4018128137.23.1797269616123;
        Mon, 14 Dec 2026 09:33:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:35 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 37/39] doc/functional-gap: Document controller mode test case
Date: Mon, 14 Dec 2026 12:32:52 -0500
Message-ID: <20261214173255.1070867-38-luiz.dentz@gmail.com>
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

Describe the controller being configured in the mode ControllerMode sets
even if it was left powered in another one.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-gap.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 28ff371adfd3..acb6b9732d49 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -255,3 +255,22 @@ test_gap_rfcomm_power_cycle
 
 :Notes: As for test_gap_discoverable_power_cycle, the controller is
 	turned off with ``power off`` rather than **rfkill(8)**.
+
+test_gap_controller_mode[dual|bredr|le]
+---------------------------------------
+
+:Setup: One host, running `bluetoothd` with ``ControllerMode`` set to
+	the parameter, and `bluetoothctl`. As for every test, the controller
+	is powered on before `bluetoothd` starts, and may have been left in
+	another mode by a previous test.
+
+:Steps: ``mgmt.info``.
+
+:Expected: The current settings include ``br/edr`` and ``le`` with
+	``dual``, ``br/edr`` and not ``le`` with ``bredr``, and ``le`` and
+	not ``br/edr`` with ``le``.
+
+:Notes: BR/EDR can only be enabled or disabled while the controller is
+	powered off, so `bluetoothd` has to power it off to switch the
+	mode, which it did not do, leaving the controller in the mode it was
+	found in, e.g. BR/EDR enabled with ``ControllerMode = le``.
-- 
2.56.1

