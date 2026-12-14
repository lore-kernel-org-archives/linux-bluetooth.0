Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269615;
	b=K3NpRXLadtwftM6kwwubZAB3NBF1o+w9b2oDrs6BKMVIgLFDLa3AxzChvcm5EhFYCnus
	 3T06N21rCrOh1p4SJYC/l3Qurm4y8BGS7gCAQdO+9qvt6TaySEfx8TKHGLuqWB5o8pZyU
	 t70dIcoZ8zsvPKPOEATgkvXPWK7qNA/sUoG//mcH6eVKJ3TTlZL1QpVEo41B1nZmhOvT2
	 NweP4phLnARSM5mq+bU8jRb7PhR0Ja+SddCHZOChpKeN6gkEcalXhisLqLuqOA1fqCqoP
	 57H3sKbJBeq1jXfQjX3UYV9tbupVDuXvBsoV1dUQ1hnjlMPhWTfqS2qATg0UIHDMDNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JKmMwnf1hcfhTIJoxgZeZb1xViJix/C6kQYjTFgFh0s=;
	b=km5IEUe0hPEW0Mh+fvPkKVBLT0+g9Do+gQBoILw7flrPd5Cv8zNCAIr226QfHihlUy0N
	 xJd+LgfJNedebYTKoQ9JzgV9bZ6t6iZUETcElXVObI+ZwODAqsjxlY3/o9SeIo96FlC3k
	 id2b5c0dy/dmOdmYDzQe5xY3EdIle4QWO9dtvfUc0eA0i1Y2BkfzxlE7j8vxNFJKkpeJF
	 Dto+Z06yewRMZTbXizZVwBKNvH1wzgdHRAB52ajn8LztMsxOlk2QMFMeXsWbKDnTKNL65
	 /ZDw69uGlOZEZUJ/bEkWLhMcZ9nIakdwmYmxr11JnV3ZyrBZozqlVf3BN1zYJLApFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4SREop1;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DA0606A334
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DA0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4SREop1
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9908c849564so949637241.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269614; x=1797874414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JKmMwnf1hcfhTIJoxgZeZb1xViJix/C6kQYjTFgFh0s=;
        b=a4SREop1y1g9ZTK7oE7ylQArawfTIw6d4nf3EK+uswGjukDqUQPWPLJn9yn27RNRSA
         smNlvq9hLWUQ/OR38iHqmi8HkEhy04JfPEqcvg23IjhflVtVxAxZVEJMNYOHT87lWz2C
         TgzspZI4YS/TiXbAPFg7GDBjFVQuA8RlhiiXQKmcV6dLXu+wkk++ywUR6MOCJaGJyMUE
         xBl74BrFbSX3Yic+cNsQgxZdMXtX6ziw4lyAKLo09jxhFCQzRANuKLVJ4VnJI2WwqMsv
         I7LOFEwMnBpqfabvcXHI0fjQcqrEyumOReWWQksJ81225Yhi2UDJxAqh1OZCpBo+ZX00
         mTnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269614; x=1797874414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JKmMwnf1hcfhTIJoxgZeZb1xViJix/C6kQYjTFgFh0s=;
        b=xjTCPzWThEl5OgVMuigmohnSqVyBiSaQLsCL4G+zWwISOVqJfCHzuky8K+yGvMERFq
         8TAma7oZJgT5IsFvwGoXXq3XaqJPdZUmDe+0Su9Xcw80rQlHg+Z8hwpF+xZ1I0MTLO2a
         q0jLjoVWtSq2u37Pr95k8GJxUId4jHJK7YsPEAC7ViNU5j0wFXfyrVZ64Psxfq0/3yWH
         kmpAS6t2rdBKew6Fhok0Po6LG8sfeETIrbrlk6ylbhjsLVDG6YyRlUZyIYLu9V/kNUZD
         ivYEGxql/8Hj4XZZFBgkECsMw+qDkTYBJrw7A4loBrW559Vwa286eKIpCTI0o+kJoih8
         nRrg==
X-Gm-Message-State: AB4q+uGTVU/WTDLuefIlmjI6kJZ0acceTH5ug0a0kX9sI4+3Z8MjOIIQ
	/0PpdNNNfLVDoZFdl/JvCyqigli6jnzOGvPqmhzAZEhXHUz+GF/wFTeNVMnS8J+d
X-Gm-Gg: AZFdTZff1PA+web9I/s/ZPl9O5AocObhK4RWy1Igdcx9yfZnWYj59qDkyFro1jiMbar
	32yCjEA3O147qiGssci8ht3i6JY1vEeF2Dvv9O6M8vsxAG4iGQBqERB8Z0r7NR3MhmUamKe8ZCQ
	bFxQLgymbcSGDVvElPzKgF9cWyGk5fDyT8SSh/fhM6/o+26kdeGP8DgFa5oq+BZ/d9tmHbfmCDG
	aEtMS6jr2krVqiY2MKDNzh1p5d0shWfIntAlL+u0UCLkSaLSsSUXwS89V/ppJcvSwrEfQzBLPrR
	Z6ZFZKsUhR5frG6bFQIAMkUVbx3elehGVE3Jc2KrdYx2JYjf3SnbQco+8j0hSJ6HRYwt6hG1wjE
	lWQH5XPkPKQ4Hhx4Tfq6Y37Ie/ZZFdYB75iyIGWyyqVOz8hh8IgjdHgZRmMoucyG7fW/mMlcRzR
	aqfyttmI1aJXBNQlc8YHySkfPFOodgEGRdYjn+LIl2CaEAYbRRn4RQczAWGOZmN1l64qHskubL6
	GHi+mJ6Qn6NanNMWm/enegEuWJvJBKUVL5YRVB8CroUV6CgnCQWK8NtCgD8RsajRipxBZPuLM1s
	PBdFPDFhSy0Splw42a6j9PbjXnpwkq/mfB2X23MOw1gaAeoR9jo2wEzr5Y6OC6e43TKH36kn7Rl
	8Q7JySJW4xf9CoNqefzau+GqRRW/yTSWfbDQ+Y6pZzFtWyuPCVYtJ0DAHY/ELPrT3Sq6mDP1/JM
	IljQ==
X-Received: by 2002:a05:6102:3f07:b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7db88f37f06mr4063866137.6.1797269614424;
        Mon, 14 Dec 2026 09:33:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 35/39] doc/functional-bap: Document unicast with inquiry test case
Date: Mon, 14 Dec 2026 12:32:50 -0500
Message-ID: <20261214173255.1070867-36-luiz.dentz@gmail.com>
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

Describe a unicast stream of a dual-mode initiator running while it
inquires for, or is discovered over BR/EDR by, a third host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 2be6aefe339f..0eb60d5c8996 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -306,6 +306,29 @@ test_bap_unicast_power_cycle
 	through the mgmt interface rather than **rfkill(8)**, as the
 	emulated controllers cannot be blocked.
 
+test_bap_unicast_inquiry[inquiry|inquiry-scan]
+----------------------------------------------
+
+:Setup: As in `UNICAST`_, except the initiator runs `bluetoothd`
+	without ``ControllerMode = le``, so it also uses BR/EDR, e.g. a
+	phone or computer, and a third host runs `bluetoothd` and
+	`bluetoothctl`, see **functional-gap(7)**.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports.
+	2. With ``inquiry``: host2 runs ``client/scripts/gap-discoverable.bt``
+	   and the initiator ``scan bredr``. With ``inquiry-scan``: the
+	   initiator ``discoverable on`` and host2 runs
+	   ``client/scripts/scan-bredr.bt``.
+	3. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. With ``inquiry``, ``Device <host2 bdaddr>`` on the initiator.
+	   With ``inquiry-scan``, ``Device <initiator bdaddr>`` on host2.
+	3. Both transports are still ``State: active``.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

