Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798418276;
	b=Y5pG7vPQUfuHZJW4TVZDvGR/bpQkt6ALv9ivEpqyGT/oqOtmoScVyKwVP2LgSy7DJusp
	 vO6OM4FT1oryaW3eVrm50Ol5qqJ5EsQUW8vHYrYIo6KC/tYB60JAp0jeay3S8yV6rl/T1
	 bRCkSHRmV37wFa4W35l2L8uKwCjONU1YdpVNRGOFh9Bo3Lo2rW7mF5GO2oN+0b9fAByAQ
	 OF+Z8v4qk9VtZJag5RGAprnc82SJDr8bxAVEJVsqT6kTczovpKH2mtBJMoxLzvPoCfnbm
	 9G7WOSTHySVLc3SJ6Z9kY4CrljhV/Eo+usJ/JNjc9w7286coXlgtNR9YBbyDpI5Np5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418276;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oVbLPVMmeZO6r+Phe18fN0m+fAQULdhlwOClJLhHofY=;
	b=QpXIeqGYlUmrmSLGdMxx470zUm6gIgExrA0kiZ0cGKz/zP5O3RPTyoHRl4GDtYl3SKEv
	 Q1JoFZr42h6thrkbG5so37IReevZDKzwPXQMnCNIQXMMos80+Uvh9ro/XoZm/fO3IppTR
	 OCbjVrG2/2OJm9eLOWAfQAImkRe78JoffD/SCEsmZdgPOpWo1dQ8cN+XdKxb4LTV5lfq7
	 1vPhFpDbXu1AUefpG/QUFw4aYaftu1tGbErzCXOVd589Z1fMWk3ZQAmNuEE7jp63l15AY
	 FCvo22eHLzfs1nWoZ74dey1FhTOV99zaHvnByrqGtrLgFU6dVjFxDYGuCvWdEdcdR1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfW1lewq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14663606A32E;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfW1lewq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798418275;
	b=KxL+Tbj1u0SP4auY4XpXdAAaOW6GXwIA1fU59/rKsbQAjVqKnwi4jBBYCnXyV/A+n9nZ
	 RgZLPPZvFC1IhHZ34Fvmq6n2byomC3JYGVInJBM9W7DDw+kM9Y2QNx+ix3nhQUhtZIN8n
	 wvVJjO7L4981gO+09UOFuSC0/bVgLzkXmeODZNg8Lhb+8nvfG5hs4djwy8k2oACIVcYtp
	 91ReNxyix3Sr7PxW2XD6vWKB1CyeoazWDOqGm2Hbe7m9q0Xg7KrtyBeK+9x9KeqsM1i0d
	 dsNsydDxivtlYNsiaMDWkFmeMfm/oOdJUDNdNKeUhg6wwLSEQ0nZ4eG47ca8a19KxoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798418275;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oVbLPVMmeZO6r+Phe18fN0m+fAQULdhlwOClJLhHofY=;
	b=la3xeuDdW/b8VxZBOO9d9jbC1pVi/AM7O9mVVQlPMXoDFVErOHdAkjeTw8carkSOVbYZ
	 zjxP74AaMUhQvk4nHX2ysKE6onKRMCkdMq9AUKXW5eyxZmtKJQAxt0LThreiAs54NKyZk
	 nuqwBobzktNVdFvUon0gEKoSgjO0Oct5Ml/Co5Fp9WRZGdq+M9kXTVNsMgESSSATb6Q55
	 Oz2T0E9kGj68a1KJVWajGZvpjB5lzgOTp3k1Vc+I1UoDHeYWN5h1DkxzQiJAQIfU9jYIe
	 VcGWRypmPFa2zRF62HZ3JBQqAo6ScznNFaZzoXsFLIcxzXSBUXY8Uz/7+FQbZB0TeDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C8DB1F000D9;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418275;
	bh=oVbLPVMmeZO6r+Phe18fN0m+fAQULdhlwOClJLhHofY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VfW1lewqR743kJZIiiL5o6ddgsxH6ZFw0I/IggDICzT+tcXCrwoMoIdUYaSqmysHd
	 GmfI78ZU3yL6g81ZjsdaXpgaTANjMLJApyuoXW2A6tU/vIWo1/KGBgLonusTHt21vm
	 RIHREcpGYa7tAUokHml6I0Exy8oBLkC+iE5ksQFI8f5BDQaQdrPWLtiCpq9ho0bh6n
	 qYXYp8ABvZZJCz7t6r+s0hvXl/dmw9vUGGYOuU/tPPBlVYXaE4dMU4PMmPA29ga7fW
	 e7xo0BEpEQQvCoZMdlYPj/T3nqXxqpoJzsB6rip7TyQKbl6GWb4wmwi1++P8oJ5G9h
	 RDnU+tCLooBuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 765C158225;
	Mon, 28 Dec 2026 00:37:54 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Subject: [PATCH bluetooth-next 0/3] Bluetooth: L2CAP: Fix the reassembly of
 received frames
Date: Sun, 27 Dec 2026 19:37:55 -0500
Message-Id: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0WNQQrCMBREr1L+2kATJIJXERc/cWojMSn5aamU3
 t2oC5ePx7zZSFAChM7dRgVLkJBTA33oyI+c7lDh1phMb6w25qRcnFFzrqOKxvOkClgETxdfyvP
 R2561HRjUAlPBENZv/EL/XcJa6frzMrsHfP080L6/ARaGkEWOAAAA
X-Change-ID: 20261227-bluetooth-l2cap-reassembly-ca4c60a16fae
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, stable@vger.kernel.org, 
 Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798418275; l=1438;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=HdvOgbpf7Grps5MYRjWYFK+P25MDuFQE7HcO8y39QgE=;
 b=Dm3+m4evbMmwvDzTRP2iRL+NZ/l3/KCQx7tEwq8hFh8bpzLgyIcVZe2xpHrN9lwSc+lYMAVHB
 /NzB2fw4/ycCxNZ46zXwW2wndZgDj40QxZ/6FSUde5q6ZQquKtKEvHo
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com

Three bugs in how l2cap_recv_acldata() puts fragments together: a pending
frame is used after l2cap_conn_del() freed it (patch 1), and frames are lost
if they are close to 64 KiB (patch 2), or if their length field is split
and they do not fit into the first buffer (patch 3).

All three were found in a review of the code, not in use. They were
reproduced under QEMU and on an MT6835 tablet with a virtual controller, a
small test module. Of 18 long frames, 4 were answered before and 18 after.
For patch 1 the module has to force the timing. No real device that sends
such frames was tried. I can post the module if it is of use.

The tablet runs 7.4 with Haipeng Lin's port. The code in question is the same
there as in bluetooth-next, apart from line numbers.

The patches, tests and changelogs were written with Claude (Anthropic), and
Gemini (Google) found the bugs. The patches say so.

---
Matt Cabrices (3):
      Bluetooth: L2CAP: Fix use-after-free when data arrives during disconnect
      Bluetooth: L2CAP: Fix reassembly of frames close to 64 KiB
      Bluetooth: L2CAP: Fix length of frames whose length field is split

 net/bluetooth/l2cap_core.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261227-bluetooth-l2cap-reassembly-ca4c60a16fae

Best regards,
--  
Matt Cabrices <mattcabrices@gmail.com>


