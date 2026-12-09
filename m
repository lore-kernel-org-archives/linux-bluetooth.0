Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784337;
	b=Z8gOyvQPuBC1w+xnqHC5CS/HXszOMVkDhcY18NGbq/qqEYRi0D0i52QePZcXCUV6NuTj
	 ++wEbhyh11xWOhPJqOwmxQonuCm4LnA+DooCY09BXFGnhedIoGxPH+snoefkUnoilw0Lt
	 nhH7K070pIaG4up/nicW9zaqaHbZC72Ajsdrn3pyvIah0ZUO/tWXMIKTCuZnFSajS0fyO
	 HWii3644v/TiWgJ6vuAwAmGiVB+rKTOOjpmLLwPsQg3EWpnZhOSwPowE1aK3mWq0VCTwj
	 +V+9X9e7D0be2UW1mJ5OEFnR17oVGYPvz2dHg9nE5qc8TB3VM/aT74LIVCFNdPIFNUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=0H8I0uuVgk0mbnncv6/nYSb9gDCA0fL+Y66rxEhhxnk=;
	b=YVWcYNqHDQbpN6QKadQSZN70GfAByJ7LWXT+IJbCrJSk0clK/WFoLkD6cIXxwNBn7Tku
	 +PKRSgEwnJWcgfqKxE4ppW6o/TZPnkA3/eJ7Cv4pZOyhuc8p0WI+1527E/GnuG1wtxIND
	 TKEs9ZsNCP2XSUVqQw64lQMar95giE1tm/aAHSPRCsTlyi2qVnFyHrK7p7jR6PjQwVvRz
	 76IptfsHWMSLbnAjaTka4lK65C0FLNGB897H47a6VLBRFPtJHKHzf1iA660K0jJ9yLr+I
	 v5SwJtNHZd5FK3AfsNKS0iaq81pgGsjh3fdsFzWEoFSepm/XkMj04Cb+Lw+JREaHmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--apusaka.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RHcx/1tu";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E673606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 02:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E673606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--apusaka.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RHcx/1tu
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so533003a91.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796784337; x=1797389137; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0H8I0uuVgk0mbnncv6/nYSb9gDCA0fL+Y66rxEhhxnk=;
        b=RHcx/1tucAPQU0nuu2h/tnvjmY6+LXCU25isk0GptK+kDi/5+ZD4qru2eIHivJUcpc
         ANyyDuB0doqJBv3cM3UWQKguPDH28Wn7Q1hruOTDZUx3r14ZfVRPLKWnfX79Rgf6lho9
         inQJ4qZkoD/fOqdENDG7gIoakZCDqNXkN1o51Cscrz2U/Mj2arKh6bCjmp/uMpFIVsJX
         A4s5ENH7OfP7Oi6QQ2wmrOAABBFk8/TnWBBgS1Nzgu6fBFL/pOIAPHIa2toRP0WiBLho
         kiSYI1d8aI9cI78vRZ5OtInfclrwdCJn/0UZUBlSMOaRwHSIG15HuMkg5gt9wdvn1F0t
         xTZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784337; x=1797389137;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0H8I0uuVgk0mbnncv6/nYSb9gDCA0fL+Y66rxEhhxnk=;
        b=mvQniWL2rknKpESLDByzoX2dc6uKYqXZ6eJ1vfFELsZvcLYU2GpmAYk1ekrqslqt7I
         f4Ar9YSv3XWhlq5+4UwM8O5edZeVgQpc7b54xec1GHch6Pn/La2jr8AY3O76CO4Rdpe3
         Sn5t1uLw0fKWdK6FUWQPGLbyFlzQwTHT2IYtn928vKZhDu0Q6ogax7JOVggTcKZV8pRA
         tH6ArTB0EwWCE8/9nmuJlNcRvd0v7k3KIZwdqwnItA2P8agDnuAUJ2zRMX8bQXeMlMFx
         /OqyWESeqUxmCAyv7U2+cJPwnZ+Y/HxErPC1op2E6TTDiC0OgWw8YlBfrpMXZHBkmQfl
         GSPw==
X-Gm-Message-State: AB4q+uF2cLDW3sc645swN7MRb3vUfa9c6DXHQWO1INohzxABnI4HciOE
	ARnD20ooiHmRXjlCr5DhDWV7ityshcdzVDCNHBTbDAaTlCasu+8VruiehgIKM8ABQC0c8tuXKaG
	n1SfNp/+EjoD/q9zvUm8OiXnzstGIdFMvTXrT39Kwb/lYY6EPZIMErssIBlh2OzrLPoekxy2Wwv
	W1a1fRGKfvBi8IP02icX7QDdBgerQhxs/EyvbZ/UBoovQ6VHb8B1K6xA==
X-Received: from pjzp21.prod.google.com ([2002:a17:90b:115:b0:3b3:b1f6:b019])
 (user=apusaka job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4fc5:b0:3ad:aa1a:312e
 with SMTP id 98e67ed59e1d1-3b86f17bb27mr2089285a91.3.1796784336381; Tue, 08
 Dec 2026 18:45:36 -0800 (PST)
Date: Wed,  9 Dec 2026 02:45:25 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209024525.3378545-1-apusaka@google.com>
Subject: [PATCH BlueZ RESEND] shared/ad: Return NULL instead of false in bt_ad_has_data
From: Archie Pusaka <apusaka@google.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, James Y Knight <jyknight@google.com>
Content-Type: text/plain; charset="UTF-8"

From: James Y Knight <jyknight@google.com>

bt_ad_has_data() returns a pointer, but its NULL-ad check returns
false. In C23, false is no longer a valid null pointer constant and
cannot be implicitly converted to a pointer type, which breaks the
build. Return NULL instead.
---
 src/shared/ad.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/shared/ad.c b/src/shared/ad.c
index 236e71950..c772d4b51 100644
--- a/src/shared/ad.c
+++ b/src/shared/ad.c
@@ -1245,7 +1245,7 @@ struct bt_ad_data *bt_ad_has_data(struct bt_ad *ad,
 					const struct bt_ad_data *data)
 {
 	if (!ad)
-		return false;
+		return NULL;
 
 	return queue_find(ad->data, data_match, data);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

