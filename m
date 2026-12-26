Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798271670;
	b=aQPfwBWUHp2jxHB5hRMNnKYqxtTXC+fIYJZymY4hmHjUqHzzvs9KXNii5wtGaeb9lJpp
	 gy8xuZLy4W6oVEX+3sR3gWY/8E8flfTAxVqgwrTOQNSon3ckk9jbCMOEbSQih47paVLAD
	 SSADPqE5qYzU4RWyfxnoN7eEVFV93+8DK44Xyl2XhkUdF+YjYe+2ud4LfvYkKidMtQJG0
	 VJfYPf8Y0TPlnI8aomeBrIbIai36SOZCmIbTrFHsVRT7tt5iKZfNjvvOzkv6qUc1Z1/jx
	 XD0HE6J/EhoLzygL6LJ+QjumNgJPvkd1x6+7j536Z7Z8DzzUo/Bsmolr5rMaPMQG8Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=4w+FecuaYPtpaitqVdIAPWdg7V30mYp6nU48H2/wydY=;
	b=zTSVMwmDqdlPbwXIlm9ae7P2rQaCsiT8pOVka9PoCEK1JB4rgTKRc7CjMnCEGI8gsMBt
	 qa+BlyDqw6xQOmHsIbLynKp7WoIvo944YduK+Q/YhWc03D0T5uoxYhJRWhbZxXiJ9rBFA
	 YXfijRm6vpCjjU0Ba9EmjbK8/IBw0WWVHRmtt0etl/nU3vK/fXwJoW9R1M96v2+g9cgmz
	 chK7UDXCzN0YAOwx72ZMgHFAmrJeNo8dnWMUqhrK2amsdE2gZbbb8PIBpU/pmaUxyyFYM
	 msXmJKap30blr6kCTfnkD/to6kcUxdadutdFA9Su3J6CaPGudVfKY78TbFgq2ZbfJcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=ObHWbIyv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99E4606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 07:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=ObHWbIyv
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681dc3c31ddso3668286d50.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 23:54:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798271669; cv=none;
        d=google.com; s=arc-20260327;
        b=H5nX5w3jYF9a+lxtR1/6vgj4oGl8VEYB9lIK7HtsdJWHWThiqEPXPHvruqvONzt1hO
         1C341rV73BvatH5ut7RQM+4A37gv2/Ga8SuWjSYZH7fSRIAZWbo5jl+rDZEDOmF/v//w
         7vzJI5iHXC4TcsP/JuffXX+RygMMFQ7JxYitj00a7qtHWS1HclF5s2N9lY2etXNxYJe0
         pYEV9C+i6RxRmXic8H1le/aPUozhUNaGJWXcgPBIwzuhnitmo3GadraH1OJdz+0TDOyG
         EZ4zRph/op4qW79iC8kFTzixUtPa8dpxKdFdX0LJ6gN64D9p4/+tLR0YBDKM1vBX8/tX
         zBmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=4w+FecuaYPtpaitqVdIAPWdg7V30mYp6nU48H2/wydY=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=O3Qz5ivW4KPlkyHsGiZgu43YFr+nAUBgyGsY9sPiLXHKv8enAC9z93NfDrJhEkQDGy
         YRkcliG0xK8pQcH+IJwgAfhm5X4zbnTgTsJoJJXz0lhJpbuhYkPGfPK3Qg8A/OonAg0w
         jGVUTs4fTP79mWElLtkO6J3VqPWIGUmFC6iZ0gF4XvMsSKkEPuqA8yTi9VCWq6famzlU
         pQrkddN2C13vX9ncIaP1FryP3G8N6niVJNBkV+woQGkfgT+NiAJYGmtivKafTzwp+hPx
         pwVxnNcsYjEilU6oX/P8BxFtpT6R0+j2M6atpupMT1d9NEA+jfEUI3dGMpbm1J6PHPNM
         DTlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798271669; x=1798876469; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4w+FecuaYPtpaitqVdIAPWdg7V30mYp6nU48H2/wydY=;
        b=ObHWbIyvFEHlydHskPeY29Idb6ze8DQ897MCi/wGdGRtyY0GIp8Hp+nf6reJcOTKMp
         hbmn7bs+6KIq82VZvHeZ1p352+AWZd0id51nxgn+GmR3ZFtam2NSBcQucqd96NPITwPU
         t6veXnxZQYv3PTLXU3VxFKcx46CDFI6chDtWXdYSczCBV+1Bj4eFyyKYPtkCCAWAQ/5i
         89V2kxCa4v3fIubcj4Y3z1hSw2pIAsPBYGnHo5vkl6AYvBlPrEdr17famjCAbZyRrrDX
         Mf+J7Bfq0ETS/k7X7o2yFron6Tk6hkzX3pWqxLREzt9mkHgF8V5CsrW/k/CK6c2ULYJa
         bqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271669; x=1798876469;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4w+FecuaYPtpaitqVdIAPWdg7V30mYp6nU48H2/wydY=;
        b=zRXtZDIcVFXhyLsN7MKjjgJxzcI3ECFcs7BYfMtcOpiiWLY+aMJQu2FR0So6akkJ39
         J0VzqO3HuonSVuUxP7jxeajrkqsKVhzjxkdY/70BnHUrve9DqxWnue6rVZn6Tg6S0J6T
         2SOTN8HcnSPRJ/pvI05kgwHsU6ck9dI8vR83SZ4BezQ2FvGVs2Jjowjhy5vuD2HXfYbN
         R9Xl0XWufxRoRgjVMA7j0hzqIDS/389cfPnz8AvaI7Vb3sUmCqC7xfQlxnrWW9Uw/GIZ
         z56Z2XIBNGfj9HJg3MMDJKyrNcB0ESEXOrtYdHrWkkmZuzggbKZ6Y5Ys+Uw1FH9z1vlm
         f2hw==
X-Gm-Message-State: AB4q+uGpNh6q4w7sj8J3oCfm9e9DAup9g15HAJZq+0OOZX0tIln2Nb0V
	ZUgmR8sWtTR3EVgsy51U/VEdivzGFATQqbmv2yY8AA+aJYu27vN0+df6jU9FqSRfMGleKRwUmyn
	yW2r9JlUIXT0USy2INWDBi+xvJQ3qnBiPSTfAy82bE+wPh2LbGgtDMg==
X-Gm-Gg: AZFdTZe4/jvhJbkUHuuIJkZTS3uqG4DBSwZKj5k01AFHAdJ0WQ3uny1d/ks7oSoeuqO
	KcdFuSbQCi7wAo88e0V76kS0/YyU2Unsw4+N0thNT8PVSkov4AFMW7dTupuduAjL1q9IUX/jxb6
	EVlIzlTuuzYeX2XNesV8cNVQfD8kxXT7xrhkYztuYW5rTC2JYxrBaUGyLwJzwjfkKrjfyrZSlqp
	ylW1GINwPm2mEnDr9bAJRIIzRsD5TahMILqeDDA9TzloAslJFQauhTOaHA/6aNbUjp3XEeUH+BA
	pZhwi0+3yhwchTGTxKDzN6oPhDufz0vFQLQD0Jj5usgLLonq8m7pB9/tH3BqBot/Rfx4pGn3DZo
	azF/j3vscQnY5DBVpDLP7CyYppsh0YF6u3VByioX+Of4NdNLRlFRHc+E=
X-Received: by 2002:a05:690e:1a5a:b0:680:ca4f:9ef9 with SMTP id
 956f58d0204a3-68208cbb336mr3663664d50.49.1798271668972; Fri, 25 Dec 2026
 23:54:28 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:54:27 -0800
From: danish bhat <danish@medios.digiscrypt.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:54:27 -0800
X-Gm-Features: Aa3M54qwTtJ8ElhpsVoL3NbhsmgB1Nx8E5QfVNf9G_5HywLRgAgWudv0jW2Kj20
Message-ID: <CAC-O7y60nGUrZYxtbcMsou21K-XCegAW5s7C0Wt7GZVL2_p1uw@mail.gmail.com>
Subject: [PATCH] shared/bass: Fix leak on truncated Metadata
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If a Broadcast Receive State carries truncated Metadata,
bass_build_bcast_src() frees the Metadata of the previous subgroups but
not the buffer just allocated for the current one, so the peer can leak
up to 255 bytes with each such value. Free it as well.

Fixes: a56c7fd16230 ("shared/bass: Add initial code for handling BASS")

---
 src/shared/bass.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/src/shared/bass.c b/src/shared/bass.c
index aad1edad4..47962651b 100644
--- a/src/shared/bass.c
+++ b/src/shared/bass.c
@@ -398,6 +398,8 @@ static int bass_build_bcast_src(struct
bt_bcast_src *bcast_src,
 			for (int j = 0; j < i; j++)
 				free(subgroup_data[j].meta);

+			free(subgroup_data[i].meta);
+
 			free(subgroup_data);
 			return -1;
 		}
-- 
2.56.1
