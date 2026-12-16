Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436473;
	b=uAbNQ2t+BqbwdSGGu80/FAbgyK8Z/PunalL8yyffi7Rp2IK60ci7ByG+yKL5is5aehR7
	 kFQFipOnHplAR3Lw1nILIPODuDHT2szg4X+hzWgqLxuuIkpbR60Rw1ZzguzSnckjmqX/F
	 WmrpmoZWq+RjRiu9WsimVnKxEXeblgEh/QtsnUaawfKmttx0sIXUTuOMIIP/RR40mABah
	 6sDZNYUWvsqr4fM/2Q9Q82PLmA9Aav45Sn3JnhpP8NQabC6j5T97sgTTF/CPxMs8+tjY7
	 iUcGpy21Jne9gETIHyr6Kva/HaWvOBKSlKENAcLIUA/df5kAn6m2Xw/9jqlGm2uKjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t5Dw3Ng77vJM7+ZKC+f4YjgKjEuq2itaVl7t84QeSIU=;
	b=cEploQIgwsqTtamD8nc5J7X/qY1xWEC1iJoVOE5UX+9QOkRxWwqWgUD6aFOjSn8/H3fC
	 MFchSkLT9C5t8H2w3J1b64+7xN2kwUm3GEqlIAiuz2nro8Jla4dD9EadB96WjFlWbri2Q
	 vZ0f9n1GgyTpWQG3LO+27kOI0wFV8l/w7h9OyAsdCsxWUTSjEeVo4Ut2tHF+DgYjJYCQg
	 OirqkoSlYDSexRV40bNzU8DesJV15unNLOmjeJeHeIZM8E/afJ7ZV8OoqZh7J5jiQ9nzu
	 HUsOEzoTfnDgEGCfXGSIvvOw1mchAUl17ZnqNx0mfAovCi23ziGFewxdTSw0xULmlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7NpvW17;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FFF606A334
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7NpvW17
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e1babd683so914952241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436472; x=1798041272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t5Dw3Ng77vJM7+ZKC+f4YjgKjEuq2itaVl7t84QeSIU=;
        b=Y7NpvW17IuYCgT3k3Ud9/QbEHcY0HctLsFLT+TaLujBrGYcOsG+UX1RHQohK6/nV1G
         RDMao3qSqOmTa6z8c8dQ/FRuixOSU/oBDdtCMG29LY/4buS0KFIK72iJoCXalnTmT4IP
         ELTe1ocswuS+3DAbkKXiTNRmeK+uCgiSIUvegP0i1nmzFtoHQwmnHWzqOH8C7tabFBjT
         psNPmx3s8JiYFf1dbllOx0BA/AYCMGqSmVhhlDEBaiPcaQyT1pqOEZzFUgB2sWf4DEAp
         EmFcd5DLREiAUJPjUonm1Ey0dSs3vAkuPinAoYSGLdgtp9UW66ktmD5QylGbXu9lljvR
         F5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436472; x=1798041272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t5Dw3Ng77vJM7+ZKC+f4YjgKjEuq2itaVl7t84QeSIU=;
        b=eYOltKMur9a1dfythSbSO6fNWncEmbp6H1sqSaTDlGw0NjdS6k61XQscvmNMfzFG5c
         CbD8MSgHmazdJg1B5tpuleO2yxDoBgM60ywOWpHY+XY0939Mi1+Eb2gGb3s+4G9YcKHD
         mwM4qHKB+YuL7FsWdzivt+Rq+mHXO8AbTd7CwO05E0qTyX6KM5NKs/v0sfa3ksBtjapk
         /y8DxVlnSW4MbBclnhSS9hb0s5r2tR32/RwnKs8Kroqi3O9VWpwadLq3HeI5f7G3JCYf
         Z1D16iM5UJQ7dI1wRrmzxUocwE/OJRPjdKjEhAlrbDngUgZa+KdgTD8SXg079PLjRez1
         cqcg==
X-Gm-Message-State: AB4q+uGMfRok6XtJ1WR5Bq+H8RpEy1SU6X/DF8mqvOe+MdwSQFIbhMuJ
	CQDyjtvT5r0cuA1nWU7UB4OThknI18H7uEJnmhB7sbenzxoIwm7i8EZpEZ/LOYqL
X-Gm-Gg: AZFdTZeczUqmZkqapvAI5ptqSBt0loOT8/aL2CqHaW01yJHDp6z1Zhwt1bC06wMStim
	aVag8fePQxDzQq1Do53W/RcL9EbnidyRldq4Ojp00CW/QjDI2sRWcCqdaI5vPY/2z46Nld8z8+g
	Z5oTy7YgFJttLnJrEbjtN0gYr7QQSfsu1z9aP3vvy324CwDWy+KUGrhvOYq9mtTRQ+THnwhBYe/
	ojAGYWopgGY1H6O96C0ePOkgIuZ7NE2ShcSbvZtkoB3myLDeuZntABwnV6vbhiSDBryhQpyBnR9
	IegX9x+0Z0kGFkFuUDHcasJzdTFEby8lYixYmt+cLAJtYTBxCnsknr7m0QAMt1Aa1AcBkXF/sSH
	7q/ypVHrWAv5v58+3dYk6QCsdS8I/fCS3SD7HHXOuR8vspjyEOAvzjftm2avalHVSxsXGEUi2AH
	qcyen4JX0nTe0BOLf1jnu5lC5T9jjptxcbeLopBJTIZAHMZzX0cFIMJWuf+ltKjf6S5f5KI10LS
	PDfLMtdtAkBFDNO9K8oYPAV2tM3nn2XE9UOHEj3bDpCgyu76sX6x5PfapVzVZ0bnC7t33Jax8fc
	xGOKYN7QXzxsG34dQVqTfNA/QZPGkwOjwJESXehKRtnEN/UfDXU+xjqUzr0diBlJVE99NHyNw6U
	MBVBENMcGqlIDqUczv0kqFAnL0V5NAEV5tQE9rbmxYVYKTf1BEqLvXfS0GeBj+B2zw4rGHA36Zb
	P1
X-Received: by 2002:a05:6102:3fab:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7dbd25733f9mr1200251137.15.1797436472282;
        Wed, 16 Dec 2026 07:54:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 11/15] test: functional: add disconnection of both BAP set members
Date: Wed, 16 Dec 2026 10:54:09 -0500
Message-ID: <20261216155413.91596-12-luiz.dentz@gmail.com>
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

Stop each member advertising before it disconnects so the initiator
cannot reconnect to the first while the second disconnects. Check that
both transports disappear and both bonds remain.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 5e40e70f1102..b681202e3ef2 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1707,6 +1707,28 @@ def test_bap_unicast_set_disconnect(set_hosts):
     info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{SET_PATH}"])
 
 
+@set_host_config
+def test_bap_unicast_set_disconnect_both(set_hosts):
+    host0, host1, host2, initiator, left, right, transports = set_hosts
+
+    for member, host in ((left, host1), (right, host2)):
+        # Stop advertising so the bonded initiator cannot reconnect.
+        member.send("advertise off\n")
+        expect_all(member, ["Advertising object unregistered"])
+        member.send(f"disconnect {host0.bdaddr.upper()}\n")
+        expect_all(
+            initiator,
+            [
+                f"Device {host.bdaddr.upper()} Connected: no",
+                r"DEL[^\r\n]*\] " + TRANSPORT.format(dev_addr(host)),
+            ],
+        )
+
+    assert list_transports(initiator, (host1, host2)) == [None, None]
+    for host in (host1, host2):
+        info(initiator, host, [r"\tConnected: no", r"\tBonded: yes"])
+
+
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

