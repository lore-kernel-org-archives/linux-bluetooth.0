Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698151;
	b=fICK6CPUK9aEOqnnyjSKUaYqrsdiwJIx3F7Dgs+x6QXP7+S8M9B+Ctz12AGVX/VwYRFY
	 a7boEPaQEdT8+VJXPeMsTx97D7+3SOF01LNtRHXPaKqizh/7hawcKp1IQwk99FtbYj+QL
	 EEmk3K/p8KdfC7wJOy0nX5eTuIBeUmjS058JCKY8lNAeDiafT0oW3+rISgfGA2gTp5ohl
	 z4mBHddhy3b6tAn+JI8e0dsAOke2WewzzUoKYGLHl2kwczLOAxqX79X8+Bl6ZTIBzPwDt
	 k6S1sB7n1TQNcQIpsJYHtSzL92+jY3XsCkQ8OI7eZtaidTWQuvxcXGfPIk/H1nXDbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698151;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BuO3033O9a0BYNHm3/GEAjaenRD/jG+IRR9UA4+IYkA=;
	b=WzOig8upur0zx9StmX8Sy4qypq1b7nkbekZ4u6aJRYRKpVKn7xE0csFY4uA5Zax4WkFx
	 og01tPeup6LXFbnXw45rYNAOgqGYTSwl8n6hTpa43afZDDH/kF+8OF0W3HL0JWXdxr+RD
	 R/20bha0qweKyrx4G1aMGaUE243Z1w7hz/KkjNc4NkHfZAl5EbmPkhIlOjoNHvzC3zJlT
	 sWt1JDVNc506pT+5HUkqEM56TLxUzIsb5Hqr2+6IuVkXaJ63TDWtf2AYhzad3sGlyTyCQ
	 CF9UPT9iPc8Lwf4AKC8LptAyBjU6+BTWmHizcozHNvsBrbMaiHFVwwJh7TJLfcf6VjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AuheIczZ;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44DB606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 06:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AuheIczZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798698146; bh=BuO3033O9a0BYNHm3/GEAjaenRD/jG+IRR9UA4+IYkA=;
	h=From:To:Cc:Subject:Date;
	b=AuheIczZdakP/4H3b2xdF1SPYZN7V9kFo80GC7YSVFSoxW9WtvhMOdzez7R/daQXs
	 3vnqXgPvkhxi6mgeMzz1vC3mfICGYjqQkcGMBKssXa5hDxSokzDaVKOdbHEKT/J8qT
	 Sb9AUQe9ABYMqlZ/hLfD+PxYgEn8qe9bhuBR44+0=
Received: from caitao123456-pc.. ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 59783070; Thu, 31 Dec 2026 14:22:23 +0800
X-QQ-mid: xmsmtpt1798698143t3lfd1vpv
Message-ID: <tencent_5A0EB6B966012ADB651B5D6D25D4A5D04A08@qq.com>
X-QQ-XMAILINFO: OIJV+wUmQOUAUvXYFsgaEnMobteuCt0Il7ooOag3Ly4GfsFiwYf/LglAzHEiCT
	 XJM/MIhq7H6f2PVyChFDX3sVRASdWhYB/b2k6oAjksgS6jmWcKEL/rzC/q3yXR2nPqv1isrIwWK6
	 Fd2JjGDNTTwfXgX9jNioXfJ8apCsaPdHd1TqnX7uly4TkFZI6uu5lqUZElM1FBJqkDK70fg9x5ak
	 5ZF+RvlemVcXZZONKTzBxyt5MfQrisHaF07V6KBxDgYYpwUwZTcpeBjyX9gdQ6VumUglrU4WNj64
	 Z/z3/ypxdoehKoGSaCom5/WcW/wpgfHiYjrlWDgTzufsv0qofjT8IG+xVFTBtrHGjYCi1/gFJzcS
	 4J0a54hnm4lz22PBbTPEo01mln3yzFY74WiHWuJcl3tyWzhRi780Vj1rSqU3vU9iZgldISxe6zKr
	 sa+HeGBRXAvczGa2H7xuCZl3ZZo1ZdJhWdgI8CUjDE6o6KaUw/IIG0rHWiwK9pmHyC+7gQ6TyBHK
	 pol5zJqHSYzsDVfqVu574ZlSIAdk0GkvrbkKRwzTv1HrARPgwSak5llA8Ei7AXLj6XqHxsRq+xd9
	 GEs013znFqsMK1RxtMzV0qv7VmfA0Qv1C+2ZfPUnmhnLGv2qecYtGETcfZAWB4Gkm64sPmoxgvOM
	 yPvXCofPBRCxjcK318DGa5nFB2qnnpgUbNqODSzZTGm0zckM3axyN5YHnD9vrbWu+zU5l+ZhopdF
	 farkm49hSGpl1R93E5u+LoUwY4FPf8D1MzpV8QXWpAACZdxTo9+bc8wJjaoGZZuCFq1iYaDn7VMv
	 U64/6gEdTvhot33sn86hzEoW8FUh8aIbm6XeLxK8H6Kj20zothpalmocN0jSyQnUBIpdgzaTeCys
	 NLrs0Ala8XSqH8HagT52tvXFENNZq8VP6xaTU32qnbWklj64YwDyRCQV9kiR8XZBMvZIz8WcooW7
	 h0ww3TZIT5ca/ay/8ZDZvpVNZikQQffifEuMBfe0ks6PDkdYPvboQ7grnh0ohIda4rlI4DNPE3q3
	 OiQfpnmtnTjJAsGJdJTsJsexe4Bpw=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Tao Cai <294305068@qq.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Tao Cai <294305068@qq.com>
Subject: [PATCH BlueZ] shared/att: Fix wrong free() in bt_att_register_exchange
Date: Thu, 31 Dec 2026 14:22:12 +0800
X-OQ-MSGID: <20261231062221.282927-1-294305068@qq.com>
X-Mailer: git-send-email 2.43.0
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

When queue_push_tail() fails, bt_att_register_exchange() frees 'att'
(the caller-owned bt_att instance) instead of the newly allocated
'att_exchange' object. This causes a use-after-free for the caller and
leaks the 'mtu' allocation.

Free 'mtu' instead.
---
 src/shared/att.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 0dad42cac..a52db93eb 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -1660,7 +1660,7 @@ unsigned int bt_att_register_exchange(struct bt_att *att,
 	mtu->id = att->next_reg_id++;
 
 	if (!queue_push_tail(att->exchange_list, mtu)) {
-		free(att);
+		free(mtu);
 		return 0;
 	}
 
-- 
2.43.0

